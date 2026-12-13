/*  metaphysics/data/principles.pl -- Hugon's thirteen effata on act and
    potency (Metaphysica, Ontologia tr. I q.2 a.2 nn. VII-XIX, pp.
    281-286; sources/ocr/hugon/4-6-metaphysica.ia-HugonIVVI.txt, OCR
    slips corrected).  Pages are the running heads of that edition.

    Each effatum is a concept effatum(N) with its Latin statement and an
    English translation made for this project.  The rules use I, III,
    V, IX and X (act_potency.pl, psychology.pl, theodicy.pl);
    about/2 links each to the theses it grounds.
*/

:- encoding(utf8).

:- discontiguous effatum/2, text/3, source/3, translator/3, about/2.

concept(effatum(N), effatum) :- effatum(N, _).

label(effatum(N), la, L) :- effatum(N, _), nth1(N, ['I','II','III','IV','V','VI','VII','VIII','IX','X','XI','XII','XIII'], R), format(atom(L), 'effatum ~w', [R]).
label(effatum(N), en, L) :- effatum(N, _), nth1(N, ['I','II','III','IV','V','VI','VII','VIII','IX','X','XI','XII','XIII'], R), format(atom(L), 'axiom ~w', [R]).

effatum(1, page(281)).
text(effatum(1), la, "Omne ens mutabile componitur ex potentia et actu.").
source(effatum(1), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(281))).
text(effatum(1), en, "Every mutable being is composed of potency and act.").
source(effatum(1), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(281))).
translator(effatum(1), en, claude).
about(effatum(1), effatum(1)).
about(effatum(1), thesis(1)).
about(effatum(1), thesis(22)).

effatum(2, page(281)).
text(effatum(2), la, "Actus et potentia dividunt ens et quodlibet genus entis.").
source(effatum(2), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(281))).
text(effatum(2), en, "Act and potency divide being and every genus of being.").
source(effatum(2), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(281))).
translator(effatum(2), en, claude).
about(effatum(2), effatum(2)).
about(effatum(2), thesis(1)).

effatum(3, page(282)).
text(effatum(3), la, "Actus et potentia sunt in eodem genere.").
source(effatum(3), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(282))).
text(effatum(3), en, "Act and potency are in the same genus.").
source(effatum(3), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(282))).
translator(effatum(3), en, claude).
about(effatum(3), effatum(3)).
about(effatum(3), thesis(17)).

effatum(4, page(282)).
text(effatum(4), la, "Potentia desumit speciem ex actu.").
source(effatum(4), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(282))).
text(effatum(4), en, "Potency takes its species from act.").
source(effatum(4), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(282))).
translator(effatum(4), en, claude).
about(effatum(4), effatum(4)).

effatum(5, page(283)).
text(effatum(5), la, "Nihil reducitur de potentia in actum nisi per aliquod ens actu.").
source(effatum(5), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(283))).
text(effatum(5), en, "Nothing is brought from potency to act except by some being in act.").
source(effatum(5), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(283))).
translator(effatum(5), en, claude).
about(effatum(5), effatum(5)).
about(effatum(5), thesis(19)).
about(effatum(5), thesis(22)).
about(effatum(5), thesis(24)).

effatum(6, page(283)).
text(effatum(6), la, "Quamvis id quod quandoque est in potentia quandoque in actu prius sit in potentia quam in actu ordine generationis; simpliciter tamen actus est potentia prior ratione, natura, perfectione.").
source(effatum(6), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(283))).
text(effatum(6), en, "Although what is now in potency, now in act, is in potency before it is in act in the order of generation, yet simply act is prior to potency in notion, in nature and in perfection.").
source(effatum(6), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(283))).
translator(effatum(6), en, claude).
about(effatum(6), effatum(6)).

effatum(7, page(284)).
text(effatum(7), la, "Potentia non potest esse sine ullo actu, actus autem, ut sic, potest esse sine potentia.").
source(effatum(7), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(284))).
text(effatum(7), en, "Potency cannot be without any act; but act, as such, can be without potency.").
source(effatum(7), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(284))).
translator(effatum(7), en, claude).
about(effatum(7), effatum(7)).

effatum(8, page(284)).
text(effatum(8), la, "Idem respectu ejusdem non potest esse simul in actu et in potentia.").
source(effatum(8), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(284))).
text(effatum(8), en, "The same thing cannot be at once in act and in potency in the same respect.").
source(effatum(8), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(284))).
translator(effatum(8), en, claude).
about(effatum(8), effatum(8)).
about(effatum(8), thesis(22)).

effatum(9, page(284)).
text(effatum(9), la, "Actus in eo ordine quo est actus limitatur tantum ex potentia subjectiva.").
source(effatum(9), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(284))).
text(effatum(9), en, "Act, in the order in which it is act, is limited only by a subjective potency.").
source(effatum(9), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(284))).
translator(effatum(9), en, claude).
about(effatum(9), effatum(9)).
about(effatum(9), thesis(2)).
about(effatum(9), thesis(23)).

effatum(10, page(284)).
text(effatum(10), la, "Actus multiplicatur tantum per potentiam. ... Hinc corollarium: Actus nulli potentiae admixtus, seu actus irreceptus et irreceptivus, est unicus.").
source(effatum(10), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(284))).
text(effatum(10), en, "Act is multiplied only by potency. ... Hence the corollary: an act mixed with no potency, that is, an act unreceived and unreceptive, is unique.").
source(effatum(10), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(284))).
translator(effatum(10), en, claude).
about(effatum(10), effatum(10)).
about(effatum(10), thesis(2)).
about(effatum(10), thesis(3)).
about(effatum(10), thesis(11)).

effatum(11, page(285)).
text(effatum(11), la, "Actus et potentia sunt primo opposita.").
source(effatum(11), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(285))).
text(effatum(11), en, "Act and potency are primarily opposed.").
source(effatum(11), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(285))).
translator(effatum(11), en, claude).
about(effatum(11), effatum(11)).

effatum(12, page(285)).
text(effatum(12), la, "Non datur status medius inter potentiam et actum.").
source(effatum(12), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(285))).
text(effatum(12), en, "There is no middle state between potency and act.").
source(effatum(12), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(285))).
translator(effatum(12), en, claude).
about(effatum(12), effatum(12)).

effatum(13, page(285)).
text(effatum(13), la, "Ex duobus entibus actu nequit fieri unum simpliciter.").
source(effatum(13), la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(285))).
text(effatum(13), en, "From two beings in act there cannot come to be one thing simply.").
source(effatum(13), en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(285))).
translator(effatum(13), en, claude).
about(effatum(13), effatum(13)).
about(effatum(13), thesis(16)).

