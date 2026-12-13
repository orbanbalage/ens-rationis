# The knowledge base

Step 2 of the plan: the Logic, following Hugon's *Logica Minor* (Cursus
Philosophiae Thomisticae I, 1902) and the Aristotle and Porphyry passages
in [`sources/logic-map.md`](../sources/logic-map.md).

Step 3: the Metaphysics, with the 24 Thomistic Theses as the spine; see
[below](#the-metaphysics-the-24-theses).

```sh
swipl prolog/load.pl                                       # load everything
swipl -g run_tests -t halt prolog/tests/logic.plt          # 61 tests
swipl -g run_tests -t halt prolog/tests/metaphysics.plt    # 140 tests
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

## The metaphysics: the 24 Theses

```prolog
?- thesis_report(la, L).          % every claim of every thesis checked
L = ["Thesis I: 4/4", "Thesis II: 4/4", ..., "Thesis XXIV: 4/4"].

?- text(thesis(11), la, T).
T = "Quantitate signata materia principium est individuationis, ...".

?- compositions(angel, Os), infinite(angel, How).
Os = [existence, accident], How = secundum_quid(essence).

?- species_of_individual(michael, S1), species_of_individual(gabriel, S2).
S1 = species(michael), S2 = species(gabriel).     % Thesis XI

?- grades_of_being(man, G).                       % Thesis XVI, from the tree
G = [man, animal, living_body, body, substance, being].

?- series(1, stone, S).                           % the first way
S = [stone, stick, hand, man, god].

?- show_argument(real_distinction, la, Lines).    % Hugon's argument, p. 309
Lines = ["Nulla existentia creata est existentia ab essentia indistincta.  (Camestres)",
         "  Omnis existentia ab essentia indistincta est actus irreceptus et irreceptivus.  (minor_minor)",
         ...].
```

| File | Contents | Theses |
|---|---|---|
| `metaphysics/data/theses.pl` | The 24 theses: Latin of the 1914 decree, Lumbreras's English, the page of Hugon's commentary, the loci of St Thomas | all |
| `metaphysics/data/principles.pl` | Hugon's thirteen *effata* on act and potency (Metaphysica pp. 281-286) | I, II |
| `metaphysics/data/kinds.pl` | The kinds of being (God, angel, man, brute, plant, stone) and what is given, not derived: operations, the phenomena of bodies, substantial forms | |
| `metaphysics/data/texts_{la,en}.pl` | Thirty-one passages of St Thomas (Summa, *De Principiis Naturae*) that ground the rules, with published English; six of Hugon's Metaphysica, translated here | all |
| `metaphysics/act_potency.pl` | The three compositions (esse, essence, accident), pure act, limitation and multiplication by potency | I, II |
| `metaphysics/being.pl` | Essence and esse, the analogy of being, accidents, relation, the spiritual creature | III-VII |
| `metaphysics/cosmology.pl` | Matter and form, quantity, individuation, place | VIII-XII |
| `metaphysics/psychology.pl` | Life, the souls, grades of being, faculties, intellect and will | XIII-XXI |
| `metaphysics/theodicy.pl` | How God is known, the five ways, the metaphysical essence, creation, premotion | XXII-XXIV |
| `metaphysics/arguments.pl` | Eight demonstrations as syllogisms, proved by `prover.pl` and rendered in both languages | I, III, XI, XIV, XV, XXIV |
| `metaphysics/theses.pl` | `claim/3`: each thesis split into its clauses, each checked against the rules | all |

**Given and derived.** `kinds.pl` states only what experience or an
earlier demonstration gives: that God is the uncaused cause (Thesis XXII),
what each kind does (understands, senses, feeds, acts on another body),
whether an operation needs an organ, that bodies are extended and change
substantially. Everything else is derived. The composition of essence and
esse follows from being caused (Summa I q.3 a.4), matter and form from the
phenomena of bodies (Lumbreras on Thesis VIII), the accidental composition
from operation not being the creature's esse (I q.54 a.1-2). From those
three the rules draw the rest: God alone is pure act and infinite, the
angelic form is infinite *secundum quid* (Hugon p. 279-280), only bodies are
multiplied in a species so each angel is its own species, a form subsists
when it has an operation of its own (I q.75 a.3), so the human soul is
created and incorruptible and the others are educed and perish *per
accidens*, the degrees of intellectuality follow the degrees of
immateriality (I q.14 a.1), and so on.

**Points checked against the sources.**

- *Thesis IV, which analogy.* The thesis says "tum attributionis tum
  proportionalitatis". Hugon's Metaphysica (pp. 258-260) concludes that the
  analogy of being is *unius ad alterum*, not *plurium ad tertium*, and is
  "analogia proportionalitatis; est etiam proportionis, non formaliter, sed
  virtualiter"; St Thomas in the article the thesis cites (I q.13 a.5)
  speaks of the analogy *unius ad alterum*; Grenier (n. 503-504) gives the
  same Thomist reading. So the thesis's *attributio* is Hugon's *proportio*,
  and `analogy_of_being/3` gives proper proportionality formally and the
  analogy of one to another virtually, the latter only where one being is
  the cause or the subject of the other's esse.
- *Thesis IX and the human soul.* "Neither part has esse per se" holds of
  the forms of bodies, but the rational soul is the exception that Thesis
  XV states; Hugon says so (*Las XXIV tesis*, p. 40). The rule derives it:
  a form has esse per se only if it has an operation of its own.
- *Two references in Lumbreras's lists.* Under Thesis III he gives CG I
  cc. 38, 52-54; CG I c. 38 is "Quod Deus est ipsa bonitas", and the
  chapters on esse and *quod est* are CG II cc. 52-54. Under Thesis XIX,
  "lib. 1 cap. 76 ff." must be CG II cc. 76 ff. (the agent intellect).
- *The Latin.* Four slips of the Lumbreras page are corrected against
  Hugon: *proportionalitatis*, *accidentibus*, *qua esse coarctatur*, and a
  stray space.

**Change to the Logic.** `singular_name/1` (in `core/schema.pl`) marks a
name of one thing that is not an individual of the Porphyrian tree (God,
an angel), so that "Deus non est compositum" is a singular proposition.

## Not yet encoded

From the Logica Minor: supposition beyond distribution (appellation,
ampliation, restriction); exponibles; enthymeme, sorites, dilemma; modal
syllogisms; fallacies. The Logica Major (universals, truth, demonstration)
is still to do.

From the Metaphysics: the transcendentals beyond being (one, true, good)
and the causes (Hugon's Ontologia tr. II and IV); the five ways are
encoded as series that end in the first cause, not as St Thomas's full
arguments; the will's freedom is encoded by its object only.
