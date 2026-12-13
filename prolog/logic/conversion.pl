/*  logic/conversion.pl -- conversion of propositions.

    Hugon, Logica Minor tr. II q.3 a.2 (pp. 158-161); Aristotle, Prior
    Analytics I.2 (25a1-25b25).

    "fEcI simpliciter convertitur; EvA per accid.;
     AstO per contrap.; sic fit conversio tota."   (p. 159)

    Conversion is "per illationem": it is legitimate whenever the
    converted proposition follows from the one converted.
*/

:- encoding(utf8).

:- module(conversion,
          [ convert/3,             % +Prop, ?Kind, -Converse
            conversion_kind/1,     % ?Kind
            conversion_letters/2   % ?Kind, ?Letters
          ]).

conversion_kind(simple).
conversion_kind(per_accidens).
conversion_kind(contraposition).

%!  conversion_letters(?Kind, ?Letters)
%   The verse read letter by letter: which forms each conversion takes.
%   E also converts per accidens (second rule: "generalis autem negativa,
%   E, quae convertitur simpliciter, converti etiam potest per accidens").

conversion_letters(simple,         [e, i]).
conversion_letters(per_accidens,   [e, a]).
conversion_letters(contraposition, [a, o]).

%!  convert(+Prop, ?Kind, -Converse) is nondet.

convert(prop(e, S, P), simple,         prop(e, P, S)).
convert(prop(i, S, P), simple,         prop(i, P, S)).
convert(prop(a, S, P), per_accidens,   prop(i, P, S)).
convert(prop(e, S, P), per_accidens,   prop(o, P, S)).
convert(prop(a, S, P), contraposition, prop(a, NP, NS)) :- infinite(P, NP), infinite(S, NS).
convert(prop(o, S, P), contraposition, prop(o, NP, NS)) :- infinite(P, NP), infinite(S, NS).

%   The infinite of an infinite term is the finite term.
infinite(non(T), T) :- !.
infinite(T, non(T)).
