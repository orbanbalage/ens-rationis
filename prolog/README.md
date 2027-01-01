# The knowledge base

Step 2 of the plan: the Logic, following Hugon's *Logica Minor* (Cursus
Philosophiae Thomisticae I, 1902) and the Aristotle and Porphyry passages
in [`sources/logic-map.md`](../sources/logic-map.md).

Step 3: the Metaphysics, with the 24 Thomistic Theses as the spine; see
[below](#the-metaphysics-the-24-theses).

Step 4: the Summa Theologiae, from the beginning of the Prima Pars; see
[below](#the-summa-theologiae).

```sh
swipl prolog/load.pl                                       # load everything
swipl -g run_tests -t halt prolog/tests/logic.plt          # 61 tests
swipl -g run_tests -t halt prolog/tests/metaphysics.plt    # 140 tests
swipl -g run_tests -t halt prolog/tests/summa.plt          # 190 tests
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

## The Summa Theologiae

The Prima Pars from q.2: the treatise *De Deo uno* (qq.2-26), whether God is, how He is, or rather how He is not ("quomodo sit, vel potius quomodo non sit", q.3 prologue), how He is known and named, and His operations (knowledge, will, power and beatitude); and the treatise on the Trinity (qq.27-43), all proved; and creation (from q.44), whose texts run to q.49, qq.44-49 proved; and the angels (qq.50-64), whose texts are in, qq.50-64 proved; and the work of the six days (qq.65-74), whose texts are in, all proved; and man (from q.75), whose texts run to q.102, the end of the treatise on the first man, all proved; and the government of things (qq.103-119), whose texts are in, to the end of the Prima Pars, all proved.  Then the Prima Secundae (I-II), whose texts run to q.21 (beatitude, qq.1-5, and human acts, qq.6-21), with q.1, man's last end, q.2, the things in which happiness consists, q.3, what happiness is, q.4, what it requires, q.5, how it is attained, q.6, the voluntary and the involuntary, q.7, the circumstances of human acts, q.8, the will and what it wills, q.9, what moves the will, q.10, how it is moved, q.11, enjoyment, q.12, intention, q.13, choice, and q.14, counsel, proved.

- **Texts, I qq.2-119** (574 articles) **and I-II qq.1-21** (134 articles): every piece of every article (prologue,
  objections, sed contra, respondeo, replies) in Latin and English, as
  `text/3` facts with sources.  Latin: the Leonine text (1888) as
  transcribed by Corpus Thomisticum.  English: the Fathers of the English
  Dominican Province (isidore.co).  Generated by
  [`tools/summa_extract.py`](../tools/summa_extract.py), which matches the
  pieces of the two editions by label and stops if one is missing.
  Two places where the editions do not line up are handled and tested:
  in q.19 a.8 the English "I answer that" stands one row above its
  Latin, and in q.13 a.10 the reply "ad secundum et tertium" answers two
  objections, so the article has no separate reply to the third.
  In q.76 the prologue names articles 6 and 7 in the other order, so
  their Latin titles are swapped back (`PROLOGUE_SWAPS`).
- **Arguments, I qq.2-119 and I-II qq.1-14** (660 articles: all of *De Deo uno* and of the Trinity, and creation: the existence of God, His
  simplicity, perfection, goodness, infinity, presence in things,
  immutability, eternity and unity, with goodness and unity in general,
  q.5 and q.11 aa.1-2, how God is known by us, q.12, the names of
  God, q.13, God's knowledge, q.14, the divine ideas, q.15, truth, q.16, falsity, q.17, the life of God, q.18, the will of God, q.19, the love of God, q.20, His justice and mercy, q.21, providence, q.22, predestination, q.23, the book of life, q.24, the power of God, q.25, His beatitude, q.26, the processions in God, q.27, the divine relations, q.28, the divine persons, q.29, their plurality, q.30, what pertains to unity or plurality, q.31, the knowledge of the persons, q.32, the person of the Father, q.33, the Word, q.34, the Image, q.35, the Holy Ghost, q.36, and the name "Love", q.37, the name "Gift", q.38, the persons compared with the essence, q.39, with the relations, q.40, and with the notional acts, q.41, their equality and likeness, q.42, and their missions, q.43, the first cause of all beings, q.44, creation, q.45, the beginning of the duration of creatures, q.46, the distinction of things, q.47, evil, q.48, its cause, q.49, the substance of the angels, q.50, the angels compared with bodies, q.51, with place, q.52, their local movement, q.53, their knowledge, q.54, its medium, q.55, immaterial things, q.56, material things, q.57, the mode of their knowledge, q.58, their will, q.59, their love, q.60, their production, q.61, their grace and glory, q.62, their sin, q.63, and the punishment of the demons, q.64; and of the six days, the creation of corporeal creatures, q.65, the order of creation to distinction, q.66, light, q.67, the work of the second day, q.68, of the third, q.69, of the fourth, q.70, of the fifth, q.71, and of the sixth, q.72, the seventh day, q.73, and the seven days together, q.74; and of man, the essence of the soul, q.75, the union of soul and body, q.76, the powers of the soul in general, q.77, in particular, q.78, the intellectual powers, q.79, the appetitive powers in general, q.80, sensuality, q.81, the will, q.82, and free choice, q.83; the knowledge of bodies, q.84; the mode and order of understanding, q.85; what it knows in material things, q.86; how it knows itself, q.87; what is above it, q.88; the separated soul, q.89; the production of the first man's soul, q.90, of his body, q.91, and of the woman, q.92; the image of God in man, q.93; the first man's intellect, q.94, his grace and justice, q.95, his mastership, q.96, the preservation of the individual, q.97, and of the species, q.98, and the condition of the offspring as to the body, righteousness and knowledge, qq.99-101, and paradise, q.102; and the government of things in general, q.103, the preservation of things, q.104, their change by God, q.105, the illumination of the angels, q.106, their speech, q.107, their hierarchies and orders, q.108, those of the bad angels, q.109, how angels act on bodies, q.110, on men, q.111, their mission, q.112, the guardian angels, q.113, the assaults of the demons, q.114, the action of bodies, q.115, fate, q.116, the action of man, q.117, the production of man as to the soul, q.118, and the propagation of man as to the body, q.119; and in the Prima Secundae, man's last end, I-II q.1, and the things in which happiness consists, q.2): every
  objection, sed contra, respondeo and reply stated as an argument and
  proved.

```prolog
?- show_article(st(i, 2, 3), la, Lines).        % An Deus sit
Lines = ["I q.2 a.3. An Deus sit",
         "Obiectio 1.",
         "  Deus non est in rerum natura.  (modus tollens (secunda figura))",
         "    Si Deus est in rerum natura, nullum ens est malum.  (si unum contrariorum ...)",
         "    Aliquod ens est malum.  (invenitur malum in mundo)",
         ...
         "Respondeo (1).",
         "  Deus est in rerum natura.  (modus ponens (prima figura))",
         "    Si aliquod ens est primum movens quod a nullo movetur, Deus est in rerum natura.  (...)",
         "    Aliquod ens est primum movens quod a nullo movetur.  (modus tollens (secunda figura))",
         "      Si nullum ens est primum movens quod a nullo movetur, nullum ens est ab alio motum.  (...)",
         "      Aliquod ens est ab alio motum.  (Darii)",
         ...
         "Ad 1.",
         "  Nego: \"Si Deus est in rerum natura, nullum ens est malum\"", ...].

?- check_article(st(i, 3, 4), Problems).
Problems = [].

?- foundations(st(i, 3, 7), Fs).                % what "Deus est omnino simplex" rests on
Fs = [st(i,2,3), st(i,3,1), st(i,3,2), st(i,3,3), st(i,3,4), st(i,3,5), st(i,3,6)].

?- text(st(i, 3, 7, sed_contra), la, T).
T = "Sed contra est quod Augustinus dicit, VI de Trin., quod Deus vere et summe simplex est.".
```

| File | Contents |
|---|---|
| `summa/data/prima_pars/qNNN.pl` | Generated: `question/3`, `article/4`, the Latin and English titles, and the text of every piece, `st(i, Q, A, Piece)` with Piece `obj(N)`, `sed_contra`, `respondeo`, `ad(N)` |
| `summa/data/lexicon.pl` | The terms of the arguments, one fact per term with its Latin and English; the senses of the distinctions; how premisses are cited |
| `summa/prima_pars/q002.pl` … `q011.pl` | The articles as arguments: `conclusio/2`, `ratio/4`, `solutio/3` |
| `summa/argue.pl` | Proves an argument with categorical and hypothetical premisses: the prover of the Logic, plus the conditional moods of `logic/hypothetical.pl` |
| `summa/disputatio.pl` | Checks the form of an article and renders it |

**The structure of an article.** Each piece is an argument,
`ratio(Article, Piece, Premisses, Conclusion)`, Piece being `obj(N)`,
`sed_contra`, `respondeo` (or `respondeo(K)` when St Thomas proves the
point several ways, "tripliciter ostendi potest"), or `ad(N)` when the
reply argues.  Premisses are `Id-Form`, named after the authority or the
step (`damascenus`, `psalmus_52_1`, `sensu_constat`); Form is a
categorical `prop/3` or a hypothetical `if(P, Q)`.  `conclusio/2` states
what the respondeo determines, `solutio(Article, N, How)` how reply N
meets objection N: `nego(Premiss)` or
`distinguo(Premiss, SenseGranted, SenseDenied)`.  A premiss
`supra(Article)` is a conclusion of an earlier article; `ex(Article)`
is drawn "ex dictis" from one; `infra(Article)` is shown later
(q.2 a.1: "Deus enim est suum esse, ut infra patebit"); `subintellecta`
is a premiss St Thomas leaves unstated.  The same shape fits every
article of the Summa, so later questions only add facts.

**What is checked** (`check_article/2`, run on every encoded article):

1. every argument is valid in the moods of the Logic;
2. the respondeo proves each conclusio, and the sed contra concludes one;
3. each objection concludes the contradictory or contrary of what the
   article establishes, given the premisses of the objection the reply
   lets stand;
4. each reply strikes a premiss of its objection.  *Nego*: St Thomas's
   own conclusions contradict it (q.2 a.2 ad 1: "Deum esse ... non sunt
   articuli fidei, sed praeambula"); *distinguo*: it is false in the sense
   the objection needs, given the other premisses, which he grants and
   which must not contradict what he holds (q.3 a.4 ad 2: "esse" as the
   act of being, not known; as the composition of the proposition "Deus
   est", known).  A conditional premiss is denied by an argument of the
   reply (q.2 a.3 ad 1, Augustine on evil);
5. every `supra` is a conclusion of an earlier article, so the order of
   the questions is an order of proof: q.3 a.7 (God altogether simple)
   rests on all of q.3 aa.1-6 and on the five ways; God is eternal
   (q.10 a.2) because immutable (q.9 a.1), immutable because pure act,
   simple and infinite (q.3 aa.1, 7, q.7 a.1), infinite because
   subsistent esse (q.3 a.4).

A reply that struck the wrong premiss is caught: the tests swap the
reply to q.2 a.1 obj.1 to "nego maiorem" and the check fails.

**The five ways** are the five `respondeo(K)` of q.2 a.3.  Each starts
from what the senses show ("Certum est enim, et sensu constat, aliqua
moveri"), reaches by categorical moods a proposition about some being,
and by modus tollens against an infinite regress concludes that some
being is the first mover (the first efficient cause, the being necessary
of itself, the cause of all perfection, the governing intellect); the
last premiss is St Thomas's "et hoc omnes intelligunt Deum".  The tests
check that each way reaches the first term of the series of
`metaphysics/theodicy.pl`, and that the answers of q.2 and q.3 agree with
the metaphysics: not self-evident to us and demonstrable only a
posteriori (Thesis XXII), pure act, no matter and form, essence is esse
(Thesis III), in no genus, no accidents, altogether simple (the
metaphysics' `god_simple` concludes the same proposition), infinite
simply while the angels are infinite only relatively (Thesis II),
immutable and one.

**Choices to review.**

- Existence is rendered as a predicate: "Deus est in rerum natura" /
  "God is actually existent" (q.2 a.1 ad 2 uses "esse in rerum natura").
- Propositions whose subject is a proposition ("Deum esse est per se
  notum") take the dictum as a singular term, `deum_esse`.
- Where the objection's premiss is a scriptural attribution (q.3 aa.1-2),
  the reply is encoded as *distinguo*: *per similitudinem*, granted;
  *proprie*, denied.
- In q.3 a.3 ad 2 and a.7 ad 1 ("effectus Dei imitantur ipsum, non
  perfecte, sed secundum quod possunt") the reply is encoded as a
  distinction between perfect and deficient imitation.
- Two small extensions to the prover, in `summa/argue.pl`: an affirmative
  between two singular names converts simply ("Essentia Dei est esse
  Dei"), and a particular with a singular subject is read as the
  singular.
- A conditional that the reply denies without arguing for it gets the
  reply's own sentence as a one-premiss `ad(N)` argument (q.7 a.3 ad 3:
  "non invenitur infinitum in additione"): the check needs the denial
  stated, and St Thomas states it rather than proves it.
- An a fortiori ("multo ergo minus aliae creaturae", q.4 a.3 obj.1) is a
  conditional; the disjunction "omne ens quod non est Deus, est Dei
  creatura" (q.5 a.3 sed contra) is a conditional with a copulative
  antecedent: creatures are good, and God is good.
- Objections that say "possit esse" (q.7 aa.2-4) are encoded as the
  particular "some creature is infinite"; modality is not encoded.
- `infinite` is the divine attribute of the metaphysics, infinite
  simply; infinite *secundum quid* is a term of its own.  q.9 is stated
  over `mutable` ("Deus nullo modo est mutabilis"); "proper to God"
  (q.8 a.4, q.10 a.3) is a universal negative about `other_than_god`.
- Time, eternity and the aevum are singular names (q.10), so "aeternitas
  non est tempus" is a singular negative and the aevum is the mean:
  whole at once like eternity, admitting before and after unlike it.
- q.6 a.4 answers both objections with "et per hoc patet responsio ad
  obiecta"; both replies are the respondeo's distinction (by the divine
  goodness as exemplar, effective and final principle, granted;
  formally, denied).
- In q.12 the subject is the one St Thomas names: the created
  intellect (aa.1, 4, 7), the intellect that sees God's essence (aa.6,
  8), the essence itself, `quidditas_dei` of q.3 a.4 (a.2), the things
  seen in God (aa.9-10), man in this life using the senses of the flesh
  (a.11, so that Moses and Paul in rapture are the distinction of ad 2,
  not a counterexample).  "Deus videtur sub lumine creato" (a.5) states
  the light of glory; the replies of aa.1-13 are mostly *distinguo*,
  since St Thomas grants each authority in one sense.
- In q.13 the names "Deus", "Qui est" and "bonum" are singular terms
  (`nomen_deus`, ...), like the dictum `deum_esse`.  The sed contra of
  aa.5 and 10 concludes "aequivoce"; St Thomas answers that it proves
  only "non univoce" (a.5 ad 4, a.10 ad 4).  The ratio states what the
  premisses prove; `conclusio_dicta/4` keeps the stated conclusion and
  the reply that answers it.  The check requires that the stated
  conclusion does not follow, that St Thomas holds its opposite, and
  that the reply exists, and the rendering prints both ("Concludit:
  ...; sed probat tantum quod supra (ad 4)").  `univocal`, `equivocal` and `analogous`
  are the Logic's own division of terms.  a.7 agrees with Thesis VI:
  God's relation to creatures is of reason, theirs to Him real.
- In q.14 "intelligere Dei" (a.4) and "scientia Dei" (aa.8, 15) are
  singular terms, as St Thomas makes them the subject.  a.1 rests on
  God's immateriality (q.3 a.1), a.2 and a.4 on His being pure act, a.6
  on a.3 (He knows His essence as imitable by each thing), and a.15 on
  His immutability (q.9 a.1).  In a.13 the first two objections are
  read, as their Latin concludes ("quidquid scitur a Deo, est
  necessarium"), as Camestres to the universal negative, not as a
  modus tollens over the whole class, which would prove only the
  particular; ad 2 grants the antecedent necessary and distinguishes
  the consequent.  a.7 and a.16 have
  two conclusions each: no discursion by succession or by causality;
  speculative knowledge (of Himself only that) and practical (of things
  He makes).  A cited text is found by its id, so the ids must be
  unique; a test now checks this, which caught three ids reused for
  different texts in qq.5, 7 and 13 (renamed).
- In q.15 a.3 the thesis is St Thomas's own qualification: ideas (as
  ratio) of all that God knows by its proper ratio, exemplars of all He
  makes at some time.  The objections' instances (evil, what is never
  made, prime matter, genera and singulars) are each granted in one
  sense and denied in the other, and the sed contra, whose minor holds
  only of what is known by its proper ratio (ad 1), is encoded so.
  a.2 ad 4: the relations multiplying the ideas are relations of
  reason, not real, as Thesis VI has God's relations to creatures.
- In q.16 `being`, `true` and `good` are the transcendentals of the
  Metaphysics; a.3 proves the conversion both ways (being is true;
  the true is founded on being).  Articles answering "in one way yes,
  in another no" carry two or three conclusions: a.2 (the intellect
  composing and dividing knows truth; sense and simple apprehension do
  not), a.6 (things true by the one first truth; each created
  intellect with its own truth), a.7 and a.8 (divine truth eternal and
  immutable; created truth neither).
- In q.17 natural things are false only "secundum quid", by relation
  to our intellect (a.1, two conclusions); sense is capable of falsity
  about common and accidental sensibles (a.2), the intellect in
  composing and dividing but not about what a thing is (a.3).
- In q.18 a.2 the subject is "life properly taken" (`life_properly`),
  since St Thomas grants that "life" is also said, less properly, of
  operations (ad 1-3, each a *distinguo*).  a.4: whatever God has made
  is, as understood by Him, the divine life itself; evils are not
  (ad 4, a *nego*, as they have no idea in God, q.15 a.3 ad 1).
- q.19 a.3 keeps apart what God wills of necessity (His own goodness)
  and the things other than Himself, willed neither with absolute
  necessity nor without necessity of supposition.  a.6 ad 1 is encoded
  by the third of St Thomas's readings of 1 Tim. 2:4 (antecedent and
  consequent will).  a.9 keeps "willed as such", "willed in any way"
  (denied of evil of fault) and "willed by accident" (granted of evil
  of penalty and natural defect) as distinct predicates.  a.12 has no
  sed contra.
- q.20 a.4 states each objection's comparison as a singular subject
  ("Christ, compared with the whole human race"), so that "is better"
  and "is loved more by God" are said of the same term.
- q.21 a.4 has "showing justice" and "showing mercy" as two
  conclusions; the sed contra (Ps. 24:10, "mercy and truth") is
  encoded for mercy, as the respondeo proves justice separately.
- q.22 a.2 gives each objection as a particular counter-instance
  ("some being is by chance", "some being suffers evil") against the
  universal "whatever has being in any way is subject to divine
  providence"; each reply distinguishes the universal premiss.
- q.23 a.2 rests on a.1 ("predestination is a part of providence"),
  and a.6 rests on the same with the infallible order of providence
  (q.22 a.4). The names of the article ("praedestinatio", "the number
  of the predestined", "Peter, one predestined") are singular terms, so
  a modus tollens on them gives a universal negative. a.8 has two
  conclusions: the divine preordination is not helped by prayers, the
  effect of predestination is.
- q.24 a.1 ad 4 ("secundum rationem differt liber vitae a
  praedestinatione") answers no objection in the Leonine text; it is
  kept as its own argument. a.3 has the book's "written simply" (by
  predestination, never blotted out) and "written relatively" (by grace
  only, can be blotted out) as two conclusions.
- q.25 a.4 rests on a.3 ("what implies contradiction is not subject to
  the divine omnipotence"). a.6 has three conclusions, after St
  Thomas's twofold goodness: God cannot make a thing better in its
  essence, can make some of His things better in goodness outside their
  essence (not all: ad 4), and, simply, can make something better than
  anything He has made; obj 3-4 are answered against the third, ad 4
  granting "ex hac parte" for Christ's humanity.
- q.26 a.3 keeps St Thomas's two sides of beatitude apart: on the side
  of the object, beatitude is God alone; created beatitude, on the side
  of the act, is something created and not God. The objections are
  stated of created beatitude, which ad 1-2 distinguish (object and
  act; "finis cuius" and "finis quo").
- q.27 begins the Trinity. The texts of I qq.27-43 come from Corpus
  Thomisticum `sth1028.html` (q.27 is the last question of
  `sth1015.html`). Where the Leonine labels as "s. c." an argument that
  is answered by an "ad N" after the objections (I q.28 a.4, q.29 a.2,
  q.32 a.3), it is kept as an objection, as the English numbers it; the
  one closing reply of I q.39 a.8 is kept as a reply to all.
- q.44 begins creation. The texts of I qq.44-49 come from Corpus
  Thomisticum `sth1044.html`. Two misprinted English labels in I q.46 a.1
  ("Objection 1" and "Reply to Objection 1" for the tenth) are corrected
  in the extractor, and the translator's note at the head of I q.48 a.5
  is left out; that article's "s. c.", answered by "ad 4", is objection 4.
- q.50 begins the angels. The texts of I qq.50-64 come from Corpus
  Thomisticum `sth1050.html`. I q.52 a.2, q.54 a.5 and q.58 a.5 end with
  one reply to all the objections, kept as a reply to all. In I q.50 a.4
  the Leonine labels as "ad tertium" the reply that the good of the species
  outweighs the good of the individual; it is kept as the reply to
  objection 3, on souls.
- q.65 begins the work of the six days. The texts of I qq.65-74 come from
  Corpus Thomisticum `sth1065.html`. I qq.71-72 have one article each and
  no prologue of their own: the Leonine prints the prologue's sentence at
  the head of the first objection, and the article takes the question's
  title. I q.74 a.1's two "s. c.", answered by "ad 4-5", are objections
  4-5, and I q.74 a.3 has neither sed contra nor respondeo: St Thomas
  answers its seven objections one by one.
- q.75 begins the treatise on man. Three pieces are not in the Dominican
  translation: I q.80 a.2 ad 3 and the second argument of I q.89 a.3's sed
  contra, whose English is isidore.co's supplement (`supplied(isidore_co)`),
  and I q.76 a.3 arg. 3 (the embryo), translated here (`claude`); the
  Dominican "Objection 3" there is the Leonine arg. 4. The texts of I qq.75-89 come from
  Corpus Thomisticum `sth1075.html`, `sth1077.html` and `sth1084.html`,
  those of I qq.90-102 from `sth1090.html`, and those of the government
  of things, I qq.103-119, from `sth1103.html` (isidore.co prints the
  anchor of I q.114 a.5 as a.4's; I q.103 a.4 answers its last two
  objections at once, "Ad alia duo"). I q.90 a.3 and q.97 a.4 have
  one closing reply (`ad(all)`); I q.91 a.4 has no respondeo; I q.93 a.5
  answers its first two objections at once ("responsio ad duo prima").
  I q.78 a.1 has three replies for four objections: "Et per hoc
  solvuntur duo prima obiecta" answers the first two.
- q.28 a.4's "s. c." argues for *fewer* than four relations and has its
  own reply, so it is objection 5; the article's two conclusions are
  "not more than four" and "not fewer than four".
- q.29 aa.2-4 are about names, so their subjects are the names
  themselves ("nomen personae", "nomen hypostasis"), as singular terms.
- I q.29 a.2's "s. c." (objections 4-5 in the English) concludes
  truly that "person" differs from "subsistence" and "hypostasis", but
  from premisses St Thomas corrects in ad 4-5.
  `sed_contra_correcta/2` marks such pieces: the check requires that
  St Thomas holds the conclusion, and that each reply's argument meets
  the premiss it corrects.
- I q.30 a.3's sed contra (Hilary, Ambrose) concludes that numeral
  terms only remove; St Thomas says the authorities do not prove it
  (ad 3), so, as in q.13, the ratio proves what they do show (no
  numeral term adds anything positive) and `conclusio_dicta/4` keeps
  the stated conclusion.
- Latin article titles are St Thomas's own list in each question's
  prologue ("Secundo, utrum sit demonstrabile"); question titles are the
  Leonine ones ("De Dei simplicitate"), which Corpus Thomisticum does not
  print.

## Not yet encoded

From the Logica Minor: supposition beyond distribution (appellation,
ampliation, restriction); exponibles; enthymeme, sorites, dilemma; modal
syllogisms; fallacies. The Logica Major (universals, truth, demonstration)
is still to do.

From the Metaphysics: the transcendentals beyond being (one, true, good)
and the causes (Hugon's Ontologia tr. II and IV); the five ways are
encoded as series that end in the first cause, not as St Thomas's full
arguments; the will's freedom is encoded by its object only.

From the Summa: everything after I-II q.21 (the texts) and I-II q.14
(the arguments).
