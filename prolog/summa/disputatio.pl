/*  summa/disputatio.pl -- the form of an article, checked and shown.

    An article of the Summa is a disputation: objections (videtur quod),
    an authority on the other side (sed contra), St Thomas's
    determination (respondeo) and the replies (ad primum, ...).  The
    facts that state an article are described in core/schema.pl
    (conclusio/2, ratio/4, solutio/3); this module checks that the
    article has the form the method requires:

      1. every argument is valid: argue/3 proves its conclusion from its
         premisses, in the moods of the Logic;
      2. the respondeo proves each conclusio;
      3. the sed contra concludes one of them;
      4. each objection concludes against St Thomas: the contradictory
         or the contrary of its conclusion follows from what the article
         establishes together with the premisses of the objection that
         the reply lets stand;
      5. each reply strikes a premiss of its objection.  Nego: what
         the article establishes contradicts that premiss by itself.
         Distinguo (the sense granted, the sense denied): the premiss,
         taken as the objection needs it, is contradicted by what the
         article establishes together with the objection's other
         premisses, which St Thomas grants and which must not be false
         by what he holds.  A hypothetical premiss is denied by an
         argument of the reply;
      6. a premiss marked supra(Art) is a conclusio of an earlier
         article, so the order of the Summa is an order of proof;
      7. where an argument says more than its premisses prove, and St
         Thomas's reply says so, conclusio_dicta(Art, Piece, Stated, Ad) gives
         the conclusion as stated (I q.13 a.5 sed contra: "aequivoce"),
         answered in reply Ad: it must not follow from the premisses, St
         Thomas must hold its opposite, and the ratio states what does
         follow ("non univoce").
      8. an argument the Leonine labels "sed contra" but answers in a
         reply after the objections (I q.29 a.2, the 4th and 5th),
         sed_contra_correcta(Art, N): its conclusion is true, so St
         Thomas must hold it, and the premiss the reply corrects is met
         by an argument of that reply.

    Since every objection is valid in form, 4 and 5 are what the method
    claims: the error is in a premiss, and the reply finds it.

    check_article(+Art, -Problems) lists what fails; [] for an article
    that is in order.  show_article(+Art, +Lang, -Lines) renders it.
*/

:- encoding(utf8).

:- module(disputatio,
          [ encoded_article/1,     % ?Art
            prove_ratio/3,         % ?Art, ?Piece, -Proof
            established/2,         % +Art, -Props
            check_article/2,       % +Art, -Problems
            rests_on/2,            % ?Art, ?Earlier
            foundations/2,         % +Art, -Articles
            show_article/3,        % +Art, +Lang, -Lines
            piece_text/3           % +Art, +Piece, -TextId
          ]).

:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(library(aggregate)).
:- use_module(argue).
:- use_module(kb(core/render)).

%!  encoded_article(?Art)   an article whose arguments are stated.
encoded_article(A) :-
    user:article(A, _, _, _),
    once(user:ratio(A, _, _, _)).

%!  prove_ratio(?Art, ?Piece, -Proof) is nondet.
prove_ratio(A, Piece, Proof) :-
    user:ratio(A, Piece, Ps, C),
    argue(Ps, C, Proof).

determining(respondeo).
determining(respondeo(_)).
determining(sed_contra).
determining(ad(_)).

%!  established(+Art, -Props) is det.
%   The conclusions of the article and everything that follows from the
%   premisses of its respondeo, sed contra and replies.
established(A, Props) :-
    findall(P, user:conclusio(A, P), Cs),
    findall(Ps, ( user:ratio(A, Piece, Prems, _), determining(Piece),
                  argue:established(Prems, _, Ps) ), Pss),
    append([Cs|Pss], All),
    sort(All, Props).

%   The body of propositions an objection is measured against: what the
%   article establishes, with the premisses of the objection other than
%   the one the reply strikes.
measure(A, N, Props) :-
    established(A, E),
    user:ratio(A, obj(N), Prems, _),
    (   user:solutio(A, N, How), target(How, T) -> true ; T = none ),
    exclude([Id-_]>>(Id == T), Prems, Kept),
    findall(e(K)-P, nth1(K, E, P), Given),
    append(Given, Kept, KB),
    argue:established(KB, _, Props).

target(nego(T), T).
target(distinguo(T, _, _), T).

%!  check_article(+Art, -Problems) is det.
check_article(A, Problems) :-
    findall(P, problem(A, P), Ps),
    sort(Ps, Problems).

problem(A, unproved(Piece)) :-
    user:ratio(A, Piece, _, _),
    \+ prove_ratio(A, Piece, _).
problem(A, conclusio_not_shown(C)) :-
    user:conclusio(A, C),
    \+ ( user:ratio(A, Piece, Prems, _),
         memberchk(Piece, [respondeo, respondeo(_)]),
         argue:established(Prems, _, Ps),
         member(P, Ps), P =@= C ).
problem(A, sed_contra_not_conclusio) :-
    user:ratio(A, sed_contra, _, C),
    \+ ( user:conclusio(A, C0), C0 =@= C ).
problem(A, no_objection(N)) :-
    user:article(A, _, _, NObj),
    between(1, NObj, N),
    \+ user:ratio(A, obj(N), _, _).
problem(A, objection_not_opposed(N)) :-
    user:ratio(A, obj(N), _, C),
    \+ user:sed_contra_correcta(A, N),
    measure(A, N, Props),
    \+ ( opposite(C, X), member(Y, Props), Y =@= X ).
problem(A, correcta_not_held(N)) :-
    user:sed_contra_correcta(A, N),
    user:ratio(A, obj(N), _, C),
    established_closure(A, Props),
    \+ ( member(Y, Props), Y =@= C ).
problem(A, no_solutio(N)) :-
    user:ratio(A, obj(N), _, _),
    \+ user:solutio(A, N, _).
problem(A, solutio_not_a_premiss(N, T)) :-
    user:solutio(A, N, How), target(How, T),
    user:ratio(A, obj(N), Prems, _),
    \+ memberchk(T-_, Prems).
problem(A, premiss_not_refuted(N, T)) :-
    user:solutio(A, N, How), target(How, T),
    user:ratio(A, obj(N), Prems, _),
    memberchk(T-F, Prems),
    \+ refuted(A, N, How, F).
problem(A, granted_premiss_false(N, Id)) :-
    user:solutio(A, N, distinguo(T, _, _)),
    user:ratio(A, obj(N), Prems, _),
    member(Id-F, Prems), Id \== T,
    F = prop(_, _, _),
    established_closure(A, Props),
    opposite(F, X), member(Y, Props), Y =@= X.
problem(A, unknown_sense(N, S)) :-
    user:solutio(A, N, distinguo(_, S1, S2)),
    member(S, [S1, S2]),
    \+ user:concept(S, sense).
problem(A, supra_not_shown(Piece, Earlier, P)) :-
    user:ratio(A, Piece, Prems, _),
    member(supra(Earlier)-P, Prems),
    \+ ( user:conclusio(Earlier, P0), P0 =@= P ).
problem(A, supra_not_earlier(Piece, Earlier)) :-
    user:ratio(A, Piece, Prems, _),
    member(Ref-_, Prems), memberchk(Ref, [supra(Earlier), ex(Earlier)]),
    \+ earlier(Earlier, A).
problem(A, infra_not_later(Piece, Later)) :-
    user:ratio(A, Piece, Prems, _),
    member(infra(Later)-_, Prems),
    \+ earlier(A, Later).
problem(A, dicta_follows(Piece)) :-
    user:conclusio_dicta(A, Piece, Stated, _),
    user:ratio(A, Piece, Prems, _),
    argue(Prems, Stated, _).
problem(A, dicta_not_denied(Piece)) :-
    user:conclusio_dicta(A, Piece, Stated, _),
    established_closure(A, Props),
    \+ ( opposite(Stated, X), member(Y, Props), Y =@= X ).
problem(A, dicta_no_reply(Piece, Ad)) :-
    user:conclusio_dicta(A, Piece, _, Ad),
    \+ ( A = st(P, Q, N), user:text(st(P, Q, N, Ad), la, _) ).
problem(A, no_text(Piece)) :-
    user:ratio(A, Piece, _, _),
    \+ ( piece_text(A, Piece, T), user:text(T, la, _), user:text(T, en, _) ).
problem(A, unrendered(Piece, Lang)) :-
    user:ratio(A, Piece, Prems, C),
    user:language(Lang),
    member(_-F, [c-C|Prems]),
    term_in(F, T),
    \+ user:label(T, Lang, _).

%   nego: what St Thomas holds contradicts the premiss by itself.
%   distinguo: it does so together with what the reply grants, the other
%   premisses of the objection (which must not themselves be false).
%   A hypothetical premiss is denied by an argument of the reply.
refuted(A, N, _, _) :-
    user:sed_contra_correcta(A, N), !,
    prove_ratio(A, ad(N), _).
refuted(A, _, nego(_), F) :-
    F = prop(_, _, _), !,
    established_closure(A, Props),
    opposite(F, X), member(Y, Props), Y =@= X, !.
refuted(A, N, distinguo(_, _, _), F) :-
    F = prop(_, _, _), !,
    measure(A, N, Props),
    opposite(F, X), member(Y, Props), Y =@= X, !.
refuted(A, N, _, _) :-
    prove_ratio(A, ad(N), _).

established_closure(A, Props) :-
    established(A, E),
    findall(e(K)-P, nth1(K, E, P), Given),
    argue:established(Given, _, Props).

term_in(prop(_, S, _), S).
term_in(prop(_, _, P), P).
term_in(if(P, Q), T) :- ( term_in(P, T) ; term_in(Q, T) ).
term_in(and(Ps), T) :- member(P, Ps), term_in(P, T).
term_in(not(P), T) :- term_in(P, T).

earlier(st(P, Q1, A1), st(P, Q2, A2)) :-
    ( Q1 < Q2 ; Q1 =:= Q2, A1 < A2 ), !.
earlier(st(P1, _, _), st(P2, _, _)) :-
    part_order(P1, N1), part_order(P2, N2), N1 < N2.

%   The parts of the Summa in order.
part_name(i, 'I').  part_name(i_ii, 'I-II').  part_name(ii_ii, 'II-II').  part_name(iii, 'III').
part_order(i, 1).
part_order(i_ii, 2).
part_order(ii_ii, 3).
part_order(iii, 4).

%!  piece_text(+Art, +Piece, -TextId)
%   respondeo(K) is part of the one respondeo.
piece_text(st(P, Q, A), respondeo(_), st(P, Q, A, respondeo)) :- !.
piece_text(st(P, Q, A), Piece, st(P, Q, A, Piece)).

%!  rests_on(?Art, ?Earlier)  Art cites Earlier (supra, ex or infra).
rests_on(A, E) :-
    setof(A0-E0, rests_on_(A0, E0), Pairs),
    member(A-E, Pairs).

rests_on_(A, E) :-
    user:ratio(A, _, Prems, _),
    member(Ref-_, Prems),
    ref_article(Ref, E).

ref_article(supra(E), E).
ref_article(ex(E), E).
ref_article(infra(E), E).

%!  foundations(+Art, -Articles)  every article Art rests on, directly
%   or through others.
foundations(A, Fs) :-
    foundations_([A], [], Fs0),
    sort(Fs0, Fs).

foundations_([], Seen, Seen).
foundations_([A|As], Seen, Fs) :-
    findall(E, ( rests_on(A, E), \+ memberchk(E, Seen) ), Es0),
    sort(Es0, Es),
    append(Seen, Es, Seen1),
    append(As, Es, Queue),
    foundations_(Queue, Seen1, Fs).

%   ----------------------------------------------------------------
%   Rendering.

%!  show_article(+Art, +Lang, -Lines) is det.
show_article(A, Lang, Lines) :-
    say(A, Lang, Title),
    A = st(P, Q, N),
    part_name(P, PN),
    format(string(Head), "~w q.~w a.~w. ~w", [PN, Q, N, Title]),
    findall(Ls, ( piece_order(A, Piece), piece_lines(A, Piece, Lang, Ls) ), Lss),
    append([[Head]|Lss], Lines).

piece_order(A, Piece) :-
    findall(K-P, ( user:ratio(A, P, _, _), piece_key(P, K) ), Ks0),
    findall(K-ad(N), ( user:solutio(A, N, _), \+ user:ratio(A, ad(N), _, _),
                       piece_key(ad(N), K) ), Ks1),
    append(Ks0, Ks1, Ks2),
    keysort(Ks2, Ks),
    pairs_values(Ks, Ps0),
    list_to_set(Ps0, Ps),
    member(Piece, Ps).

piece_key(obj(N), k(1, N)).
piece_key(sed_contra, k(2, 0)).
piece_key(respondeo, k(3, 0)).
piece_key(respondeo(N), k(3, N)).
piece_key(ad(N), k(4, N)).

piece_lines(A, Piece, Lang, [H|Ls]) :-
    piece_heading(Piece, Lang, H),
    (   prove_ratio(A, Piece, Proof)
    ->  render_proof(Proof, Lang, Ls0),
        maplist([L, L1]>>string_concat("  ", L, L1), Ls0, Ls1)
    ;   Ls1 = []
    ),
    (   Piece = ad(N), user:solutio(A, N, How)
    ->  solutio_line(A, N, How, Lang, SL), append([SL], Ls1, Ls)
    ;   user:conclusio_dicta(A, Piece, Stated, Ad)
    ->  dicta_line(Stated, Ad, Lang, DL), append(Ls1, [DL], Ls)
    ;   Ls = Ls1
    ).

dicta_line(Stated, ad(N), Lang, Line) :-
    render(Stated, Lang, S0),
    (   sub_string(S0, B, 1, 0, ".") -> sub_string(S0, 0, B, _, S1) ; S1 = S0 ),
    dicta_words(Lang, N, Line, S1).

dicta_words(la, N, Line, S) :-
    format(string(Line), "  Concludit: \"~s\"; sed probat tantum quod supra (ad ~w).", [S, N]).
dicta_words(en, N, Line, S) :-
    format(string(Line), "  It concludes: \"~s\"; but it proves only the above (reply ~w).", [S, N]).

solutio_line(A, N, nego(T), Lang, Line) :-
    premiss_string(A, N, T, Lang, S),
    word(nego, Lang, W),
    format(string(Line), "  ~w: ~s", [W, S]).
solutio_line(A, N, distinguo(T, C, D), Lang, Line) :-
    premiss_string(A, N, T, Lang, S),
    say(C, Lang, SC), say(D, Lang, SD),
    word(distinguo, Lang, W), word(concedo, Lang, WC), word(nego_sense, Lang, WN),
    format(string(Line), "  ~w: ~s: ~w, ~w; ~w, ~w.", [W, S, SC, WC, SD, WN]).

premiss_string(A, N, T, Lang, S) :-
    user:ratio(A, obj(N), Prems, _),
    memberchk(T-F, Prems),
    render(F, Lang, S0),
    (   sub_string(S0, B, 1, 0, ".") -> sub_string(S0, 0, B, _, S1) ; S1 = S0 ),
    format(string(S), "\"~s\"", [S1]).

piece_heading(obj(N), la, H) :- format(string(H), "Obiectio ~w.", [N]).
piece_heading(obj(N), en, H) :- format(string(H), "Objection ~w.", [N]).
piece_heading(sed_contra, la, "Sed contra.").
piece_heading(sed_contra, en, "On the contrary.").
piece_heading(respondeo, la, "Respondeo.").
piece_heading(respondeo, en, "I answer that.").
piece_heading(respondeo(K), la, H) :- format(string(H), "Respondeo (~w).", [K]).
piece_heading(respondeo(K), en, H) :- format(string(H), "I answer that (~w).", [K]).
piece_heading(ad(N), la, H) :- format(string(H), "Ad ~w.", [N]).
piece_heading(ad(N), en, H) :- format(string(H), "Reply to Objection ~w.", [N]).

word(nego, la, 'Nego').         word(nego, en, 'I deny').
word(distinguo, la, 'Distinguo').  word(distinguo, en, 'I distinguish').
word(concedo, la, 'concedo').   word(concedo, en, 'I grant').
word(nego_sense, la, 'nego').   word(nego_sense, en, 'I deny').
