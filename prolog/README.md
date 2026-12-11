# The knowledge base

Step 2 of the plan: the Logic, following Hugon's *Logica Minor* (Cursus
Philosophiae Thomisticae I, 1902) and the Aristotle and Porphyry passages
in [`sources/logic-map.md`](../sources/logic-map.md).

```sh
swipl prolog/load.pl                                  # load everything
swipl -g run_tests -t halt prolog/tests/logic.plt     # 61 tests
```

Needs SWI-Prolog 9.

## Try it

```prolog
?- render(prop(a, animal, sentient), la, S).
S = "Omne animal est sensibile.".

?- check(syl(prop(a, sentient, animal), prop(e, stone, animal),
             prop(e, stone, sentient)), V).
V = legitimate(camestres, second, direct).

?- check(syl(prop(a, man, animal), prop(a, brute, animal),
             prop(a, brute, man)), V).
V = illegitimate([middle_distributed]).

?- reduce(camestres, P, Steps).          % read off the letters m, s, s
P = celarent, Steps = [...].

?- matter(man, stone, M), truth(prop(e, man, stone), T).
M = remote, T = true.

?- proves([m1-prop(a, animal, sentient), m2-prop(a, man, animal),
           m3-prop(e, stone, animal)], prop(e, man, stone), P),
   render_proof(P, la, Lines).
Lines = ["Nullus homo est lapis.  (Cesare)",
         "  Nullus lapis est animal.  (m3)",
         "  Omnis homo est animal.  (m2)"].
```

## Layout

| File | Contents | Hugon |
|---|---|---|
| `core/schema.pl` | The shared data predicates: `concept/2`, `label/3`, `lex/3`, `text/3`, `source/3`, `translator/3`, `about/2`, `cites/2` | |
| `core/render.pl` | Propositions, syllogisms and proofs as Latin or English sentences | |
| `core/checks.pl` | `check_bilingual/1`: every concept labelled in both languages, every text sourced, every English text with a translator | |
| `logic/data/tree.pl` | Porphyrian tree, ten categories with Hugon's derivation, transcendentals, analogy | tr. I q.1 aa.3–7 |
| `logic/data/concepts.pl` | The second intentions logic studies, as neutral IDs, with `cites/2` to the logic map | |
| `logic/data/lexicon_{la,en}.pl` | Labels and grammar, one file per language | |
| `logic/data/texts_{la,en}.pl` | The passages encoded, with sources; English Hugon marked `translator(_, en, claude)` | |
| `logic/predicables.pl` | The five predicables, ranks, definition, modes of predicating *per se*, **matter** of a proposition | tr. I q.1 aa.4–6; tr. II q.2 a.2 |
| `logic/propositions.pl` | A, E, I, O, singulars, indefinites; distribution; truth by matter | tr. II q.2 |
| `logic/opposition.pl` | The square and its four laws, equipollence, modals | tr. II q.3 aa.1, 3 |
| `logic/conversion.pl` | Simple, *per accidens*, by contraposition | tr. II q.3 a.2 |
| `logic/syllogism.pl` | The eight rules, four figures, the nineteen moods and their names | tr. III q.1 aa.2–5 |
| `logic/reduction.pl` | Direct reduction read off the mood names; *per impossibile*; *Febiferaxis* | tr. III q.1 a.6 |
| `logic/hypothetical.pl` | Conditional, disjunctive, conjunctive syllogisms | tr. III q.2 a.2 |
| `logic/semantics.pl` | A finite model of categorical propositions, used to test the rules | |
| `logic/prover.pl` | Closes a set of propositions under conversion and the moods, with proofs | |

## How it is built

**Neutral IDs, two languages.** Rules talk about `man`, `animal`,
`opposition(contrary)`, `barbara`. Each has `label/3` in `la` and `en`;
terms also have `lex/3` so that sentences agree (*omne animal*, *nulla
substantia*; *an animal*). IDs that would clash are namespaced:
`matter(necessary)` and `mode(necessary)` are different concepts.

**Texts and provenance.** Each passage is `text(Id, Lang, String)` with
`source(Id, Lang, Ref)`; `about(Id, Concept)` says what it grounds. Hugon is
quoted in Latin from the Calibre 3157 text with OCR slips corrected; every
English Hugon passage is a translation made here and marked
`translator(Id, en, claude)`. Aristotle and Porphyry in English are Owen's
(1853), marked `translator(Id, en, published(owen_1853))`. `cites/2` carries
the logic map's loci where no text is quoted.

**Derived, not listed.** The encoding states Hugon's principles and lets
Prolog draw his conclusions, and the tests check them against what he says:

- The **nineteen moods** are found by applying the eight rules to all 512
  arrangements of A, E, I, O in four figures and two directions, then
  dropping the moods "contained" in a stronger one (*aai*, *eao*: "possunt
  negligi ut non necessarii"). Both of Hugon's lists come out: with the
  Galenic figure, or with the five indirect moods of the first figure "as
  the old Scholastics did".
- The **eight rules** agree exactly with the model in `semantics.pl`
  (with existential import): every arrangement they accept is valid and
  every one they reject has a counter-model.
- The **laws of the square** follow from the truth of A, E, I, O in
  necessary, contingent and remote matter, which is how Hugon proves them;
  the traditional square of inferences is derived from the same table.
- **Matter** is derived from the predicables: a genus, difference or
  property is necessary matter, an accident contingent, a term from another
  branch of the tree remote.
- **Reduction** reads the letters of each name (*S vult simpliciter verti,
  P vero per accid., M vult transponi, C per impossibile duci*) and runs
  them; all eighteen imperfect moods with a direct reduction reach the
  perfect mood their initial names, and the vowels of *Febiferaxis obit
  terras spheramque quotannis* match a reduction *per impossibile* found by
  search for each of the fifteen moods it covers.

## For the metaphysics and the Summa

- A thesis or an article states its premisses as `prop/3` facts over
  neutral IDs; `proves/3` and `derive/3` find what follows and return the
  proof as moods and conversions, which `render_proof/3` prints in either
  language.
- `predicables.pl` already carries substance as supreme genus, the ten
  categories, being as transcendental and analogous by proper
  proportionality (not a genus), and the modes of *per se* predication,
  which the 24 Theses use directly.
- Hypothetical syllogisms cover the "Si Deus creat, existit" kind of
  argument; propositions inside them are opaque, so a thesis ID can stand in
  for one.

## Not yet encoded

From the Logica Minor: supposition beyond distribution (appellation,
ampliation, restriction); exponibles; enthymeme, sorites, dilemma; modal
syllogisms; fallacies. The Logica Major (universals, truth, demonstration)
belongs with the metaphysics and is left for step 3.
