# ens-rationis

*Thomist philosophy as Prolog, in Latin and English.*

An *ens rationis* is a "being of reason": something that exists only in the mind,
which is what logic studies. A Prolog knowledge base is exactly that.

## Plan

1. **Map the sources.** For each section of Hugon (and Glenn, Grenier), list the
   Aquinas and Aristotle passages it relies on.
2. **Encode logic.** Terms, propositions, the square of opposition, syllogistic.
   Done for the Logica Minor: [`prolog/`](prolog/README.md).
3. **Encode metaphysics,** with the 24 Thomistic Theses as the spine.
   Done for all 24 theses: [`prolog/`](prolog/README.md#the-metaphysics-the-24-theses).
4. **Then the Summa,** built on that foundation.
   Begun: I qq.2-119 (574 articles, the whole Prima Pars from q.2) and
   I-II qq.1-21 (134 articles, beatitude and human acts) as texts, and I qq.2-119 (574 articles, the whole Prima Pars from q.2: *De Deo uno*, the Trinity,
   creation, evil, the angels, the six days, the essence of the soul, its union with the body, its powers, the appetite in general, sensuality, the will, free choice, the knowledge of bodies, the mode and order of understanding, what the intellect knows in material things, how the soul knows itself, how it knows what is above it, the knowledge of the separated soul, the production of the first man's soul and body, and of the woman, the state of innocence and paradise, the government of things in general, the preservation of things, the change of creatures by God, the illumination of the angels, the speech of the angels, their hierarchies and orders, the orders of the bad angels, the angels and bodies, the angels and men, the mission of the angels, the guardian angels, the assaults of the demons, the action of bodies, fate, the action of man, the origin of the soul, the propagation of the body),
   and I-II qq.1-14 (86 articles, man's last end, what happiness consists in, what it is, what it requires, and how it is attained, the voluntary and the involuntary, the circumstances of human acts, the will and what it wills, what moves the will, how it is moved, enjoyment, intention, choice, and counsel), 660 in all,
   as proved arguments:
   [`prolog/`](prolog/README.md#the-summa-theologiae).

## Bilingual design

The reasoning is written once over language-neutral IDs. Language lives in a
separate layer:

```prolog
% core (language-neutral)
thesis(t1).
holds(t1, divides(being, [act, potency])).

% labels and texts, one fact per language
label(act, la, 'actus').
label(act, en, 'act').
text(t1, la, "Potentia et actus ita dividunt ens ...").
text(t1, en, "Potency and act so divide being ...").

% provenance for every text
source(t1, la, hugon(metaphysica, page(_))).
translator(t1, en, published(_)).   % or translator(t1, en, claude)
```

Texts with no published translation are translated here and always marked
`translator(_, _, claude)`, so they are never mistaken for a published text.

## Layout

| Path | Contents |
|---|---|
| `sources/sources.md` | The editions used, with links |
| `texts/la/`, `texts/en/` | Cleaned, numbered text units (thesis, article, paragraph) |
| `prolog/` | The knowledge base; see [`prolog/README.md`](prolog/README.md) |

## Pipeline

1. Download the OCR text of every copy of each source.
2. Compare copies of the same page; flag the spots no copy settles for human review.
3. Split into numbered units in plain text files.
4. Align each Latin unit with its English counterpart.
5. Encode the units in Prolog.
