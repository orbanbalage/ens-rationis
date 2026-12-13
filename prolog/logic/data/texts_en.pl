/*  logic/data/texts_en.pl -- English versions of the passages in
    texts_la.pl.

    Hugon's Logica has no published English translation, so every Hugon
    passage here is translated for this project and marked
    translator(Id, en, claude).  The mnemonic verses are rendered for
    sense; their Latin stays the text of record.

    Aristotle is quoted from O. F. Owen's translation of the Organon
    (Bohn, 1853; sources/ocr/aristotle/organon-owen-1...), Porphyry from
    Owen's translation of the Isagoge printed in the same volume
    (sources/ocr/porphyry/isagoge-english-owen.ccel.htm), Aquinas's In
    Peri Hermeneias from J. T. Oesterle's translation (Marquette, 1962),
    as printed on isidore.co.
*/

:- encoding(utf8).

:- discontiguous text/3, source/3, translator/3.

%   ---------------------------------------------------------------- Hugon

text(hugon_supreme_genus, en,
     "A supreme genus is one that has no genus above it, and no concept that can be predicated of it univocally. Such is substance, which presupposes no genus of which it would be a species. It has indeed the concept of being above it, but being is not predicated univocally of its inferiors.").
source(hugon_supreme_genus, en, hugon(logica, loc(minor, tr(1), q(1), a(6)), page(67))).
translator(hugon_supreme_genus, en, claude).

text(hugon_proper_proportionality, en,
     "It is proper when the notion signified by the name is found in each analogate formally and truly, though not by a notion simply the same, as being is found properly in substance and in accident.").
source(hugon_proper_proportionality, en, hugon(logica, loc(minor, tr(1), q(1), a(3)), page(47))).
translator(hugon_proper_proportionality, en, claude).

text(hugon_categories_derivation, en,
     "Every thing that exists either has from its nature that it can exist in itself, or requires by its nature to be sustained in another; there is no middle. If it can exist in itself it is substance; if it needs to be sustained in another, it is accident. ... What exists in another is either purely absolute, or purely relative, or holds a middle way, namely it is absolute with an order to something extrinsic. ... If it is something absolute, it belongs to the substance either by reason of matter, and is called quantity, or by reason of form, and is called quality. If it is purely relative, it is called relation. If finally it is absolute but connotes something extrinsic, it connotes it either as the active principle from which it flows, and it is action, or as the passive principle in which it is received, and it is passion; or as a measure in place, and that either in place absolutely, and it is where, or by the disposition of the parts in place, and it is position; or it regards the extrinsic as the measure of time, and it is when, or as the adornment and covering of the body, and it is having.").
source(hugon_categories_derivation, en, hugon(logica, loc(minor, tr(1), q(1), a(7)), page(74))).
translator(hugon_categories_derivation, en, claude).

text(hugon_categories_verse, en,
     "\"A tree cools six burnt slaves with its ardour; in the country tomorrow I shall stand, but I shall wear a tunic.\" (A mnemonic: the words stand in turn for substance, quantity, relation, quality, action, passion; where, when, position, having.)").
source(hugon_categories_verse, en, hugon(logica, loc(minor, tr(1), q(1), a(7)), page(75))).
translator(hugon_categories_verse, en, claude).

text(hugon_per_se_first_mode, en,
     "The first mode of predicating per se is when the predicate is the definition or a part of the definition of the subject. Hence it is twofold: the first mode of predicating per se primarily, when the predicate is the whole definition of the subject and converts with it: man is rational, every rational is man. The first mode of predicating per se secondarily, when the predicate is only a part of the definition and does not convert with the subject: man is an animal.").
source(hugon_per_se_first_mode, en, hugon(logica, loc(minor, tr(2), q(2), a(2)), page(132))).
translator(hugon_per_se_first_mode, en, claude).

text(hugon_matter, en,
     "If the predicate is in the subject per se, the proposition is said to be in necessary or natural matter; if the predicate is per se repugnant to the subject, the enunciation is said to be in impossible or remote matter; if it holds a middle way, neither repugnant per se nor in it per se, the enunciation is said to be in possible or contingent matter.").
source(hugon_matter, en, hugon(logica, loc(minor, tr(2), q(2), a(2)), page(131))).
translator(hugon_matter, en, claude).

text(hugon_indefinite, en,
     "In necessary matter the subject supposes distributively, but in contingent matter it supposes particularly. ... \"A circle is round\" is equivalent to \"every circle is round\". ... \"A circle is of iron\" implies only \"some circle is of iron\".").
source(hugon_indefinite, en, hugon(logica, loc(minor, tr(2), q(2), a(2)), page(133))).
translator(hugon_indefinite, en, claude).

text(aquinas_indefinite_by_matter, en,
     "philosophers sometimes use indefinite negatives for universals in the case of things that are per se removed from universals; and they use indefinite affirmatives for universals in the case of things that are per se predicated of universals.").
source(aquinas_indefinite_by_matter, en, aquinas(in_periherm, book(1), lect(11), n(9), edition(oesterle_1962))).
translator(aquinas_indefinite_by_matter, en, published(oesterle_1962)).

text(aquinas_matter, en,
     "If the predicate is per se repugnant to the subject, as excluding the notion of it, it is said to be an enunciation in impossible or remote matter; for example, the enunciation \"Man is an ass.\"").
source(aquinas_matter, en, aquinas(in_periherm, book(1), lect(13), edition(oesterle_1962))).
translator(aquinas_matter, en, published(oesterle_1962)).

text(hugon_contradiction_def, en,
     "Contradictory opposition is between two propositions with the same subject and predicate, of which one is universal and the other particular, one affirmative and the other negative; or between two singulars, of which one is affirmative and the other negative: Peter runs, Peter does not run.").
source(hugon_contradiction_def, en, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(153))).
translator(hugon_contradiction_def, en, claude).

text(hugon_letters_verse, en,
     "A asserts, E denies, both universally. I asserts, O denies, both particularly.").
source(hugon_letters_verse, en, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(154))).
translator(hugon_letters_verse, en, claude).

text(hugon_law_contradictories, en,
     "Contradictories can in no matter be true together or false together.").
source(hugon_law_contradictories, en, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(155))).
translator(hugon_law_contradictories, en, claude).

text(hugon_law_contraries, en,
     "Contraries can in no matter be true together; but they can be false together in contingent matter, though not in necessary matter.").
source(hugon_law_contraries, en, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(155))).
translator(hugon_law_contraries, en, claude).

text(hugon_law_subcontraries, en,
     "Subcontraries can in no matter be false together; but they can be true together in contingent matter, though not in necessary matter.").
source(hugon_law_subcontraries, en, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(155))).
translator(hugon_law_subcontraries, en, claude).

text(hugon_law_subalterns, en,
     "In necessary matter, if the subalternant is true, the subalternate will be true; if the subalternant is false, the subalternate is false; but in contingent matter the subalternant can be false and the subalternate true.").
source(hugon_law_subalterns, en, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(156))).
translator(hugon_law_subalterns, en, claude).

text(hugon_modals, en,
     "Necessary is equivalent to the universal affirmative sign, impossible to the universal negative sign. Hence necessary and impossible are opposed as contraries. Possible is equivalent to the particular affirmative sign, so impossible and possible are opposed as contradictories; contingent is equivalent to the particular negative sign, so necessary and contingent are opposed as contradictories.").
source(hugon_modals, en, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(156))).
translator(hugon_modals, en, claude).

text(hugon_conversion_verse, en,
     "E and I convert simply; E and A per accidens; A and O by contraposition; and so the whole of conversion is done.").
source(hugon_conversion_verse, en, hugon(logica, loc(minor, tr(2), q(3), a(2)), page(159))).
translator(hugon_conversion_verse, en, claude).

text(hugon_equipollence_verse, en,
     "Negation before the sign gives the contradictory, after it the contrary, before and after the subaltern.").
source(hugon_equipollence_verse, en, hugon(logica, loc(minor, tr(2), q(3), a(3)), page(162))).
translator(hugon_equipollence_verse, en, claude).

text(hugon_equipollence_signs, en,
     "\"Not every\" is \"some ... not\"; \"every ... not\" is as \"none\". \"Not none\" is \"some\"; \"none ... not\" is worth \"every\". \"Not any\" is \"none\"; \"not some ... not\" is worth \"every\". \"Not either\" is \"neither\"; \"neither ... not\" amounts to \"both\".").
source(hugon_equipollence_signs, en, hugon(logica, loc(minor, tr(2), q(3), a(3)), page(162))).
translator(hugon_equipollence_signs, en, claude).

text(hugon_syllogism_rules, en,
     "There must be three terms: major, middle and minor. The conclusion must not take them more widely than the premisses. The conclusion may never contain the middle. The middle must be taken universally once at least. If both premisses deny, nothing follows. Two affirmatives cannot produce a negative. Nothing ever follows from two particulars. The conclusion always follows the weaker part.").
source(hugon_syllogism_rules, en, hugon(logica, loc(minor, tr(3), q(1), a(3)), page(178))).
translator(hugon_syllogism_rules, en, claude).

text(hugon_figures_verse, en,
     "Subject then predicate in the first; predicate twice in the second; subject twice in the third (said of the middle term).").
source(hugon_figures_verse, en, hugon(logica, loc(minor, tr(3), q(1), a(4)), page(181))).
translator(hugon_figures_verse, en, claude).

text(hugon_galenic_moods_verse, en,
     "(First figure) Barbara, Celarent, Darii, Ferio; (Galenic) Bamalipton, Camentes, Dimatis, Fresapno, Fresisonorum. (Second) Cesare, Camestres, Festino, Baroco. (Third) Darapti, Felapton, Disamis, Datisi, Bocardo, Ferison.").
source(hugon_galenic_moods_verse, en, hugon(logica, loc(minor, tr(3), q(1), a(5)), page(189))).
translator(hugon_galenic_moods_verse, en, claude).

text(hugon_scholastic_moods_verse, en,
     "(First figure) Barbara, Celarent, Darii, Ferio; (first, indirect) Baralipton, Celantes, Dabitis, Fapesmo, Frisesomorum. (Second) Cesare, Camestres, Festino, Baroco. (Third) Darapti, Felapton, Disamis, Datisi, Bocardo, Ferison.").
source(hugon_scholastic_moods_verse, en, hugon(logica, loc(minor, tr(3), q(1), a(5)), page(190))).
translator(hugon_scholastic_moods_verse, en, claude).

text(hugon_reduction_verse, en,
     "S wants simple conversion, P conversion per accidens, M wants transposing, C leading through the impossible.").
source(hugon_reduction_verse, en, hugon(logica, loc(minor, tr(3), q(1), a(6)), page(195))).
translator(hugon_reduction_verse, en, claude).

text(hugon_febiferaxis, en,
     "\"Febiferaxis obit terras spheramque quotannis\" (a mnemonic without sense; its vowels give, mood by mood, the conclusion of the perfect mood used in reduction per impossibile).").
source(hugon_febiferaxis, en, hugon(logica, loc(minor, tr(3), q(1), a(6)), page(199))).
translator(hugon_febiferaxis, en, claude).

text(hugon_conditional, en,
     "In the first figure the legitimate mood is ponens and the conclusion affirmative, by the rule: the condition being affirmed, the conditioned is affirmed. In the second figure the legitimate mood is tollens and the conclusion negative, by the rule: the conditioned being denied, the condition is denied.").
source(hugon_conditional, en, hugon(logica, loc(minor, tr(3), q(2), a(2)), page(209))).
translator(hugon_conditional, en, claude).

text(hugon_conjunctive, en,
     "The second mood is tollendo ponens, when one is denied in the minor so that the other is posited in the conclusion. This mood is not valid of itself, because two contraries can be false together.").
source(hugon_conjunctive, en, hugon(logica, loc(minor, tr(3), q(2), a(2)), page(210))).
translator(hugon_conjunctive, en, claude).

%   ------------------------------------------------------------ Aristotle

text(aristotle_syllogism_def, en,
     "a syllogism is a sentence in which certain things being laid down, something else different from the premises necessarily results, in consequence of their existence.").
source(aristotle_syllogism_def, en, aristotle(prior_analytics, bekker('24b18-20'), edition(owen_1853))).
translator(aristotle_syllogism_def, en, published(owen_1853)).

text(aristotle_dictum_de_omni, en,
     "for one thing to be in the whole of another, and for one thing to be predicated of the whole of another, are the same thing, and we say it is predicated of the whole, when nothing can be assumed of the subject, of which the other may not be asserted, and as regards being predicated of nothing, in like manner.").
source(aristotle_dictum_de_omni, en, aristotle(prior_analytics, bekker('24b26-30'), edition(owen_1853))).
translator(aristotle_dictum_de_omni, en, published(owen_1853)).

text(aristotle_opposition, en,
     "I say affirmation is opposed to negation contradictorily, the affirmation which signifies the universal to that which is not universal, as \"every man is white,\" \"not every man is white,\" \"no man is white,\" \"some man is white.\" But contrarily is between universal affirmative and universal negative, as \"every man is white,\" \"no man is white,\" \"every man is just,\" \"no man is just.\" Wherefore it is impossible that these should at one and the same time be true.").
source(aristotle_opposition, en, aristotle(de_interpretatione, bekker('17b16-23'), edition(owen_1853))).
translator(aristotle_opposition, en, published(owen_1853)).

%   ------------------------------------------------------------- Porphyry

text(porphyry_genus, en,
     "genus is that which is predicated of many things differing in species, in answer to what a thing is, e. g. animal.").
source(porphyry_genus, en, porphyry(isagoge, c(2), edition(owen_1853))).
translator(porphyry_genus, en, published(owen_1853)).

text(porphyry_species, en,
     "species is what is arranged under genus, and of which genus is predicated in reply to what a thing is: moreover, thus species is what is predicated of many things differing in number, in reply to what a thing is.").
source(porphyry_species, en, porphyry(isagoge, c(2), edition(owen_1853))).
translator(porphyry_species, en, published(owen_1853)).

text(porphyry_difference, en,
     "difference is that which is predicated of many things differing in species in answer to the question, of what kind a thing is, for rational and mortal being predicated of man, are spoken in reply to what kind of thing man is, and not as to the question what is he.").
source(porphyry_difference, en, porphyry(isagoge, c(3), edition(owen_1853))).
translator(porphyry_difference, en, published(owen_1853)).

text(porphyry_property, en,
     "in the fourth place, it is that in which it concurs (to happen) to one species alone, and to every (individual of it), and always, as risibility to a man; for though he does not always laugh, yet he is said to be risible, not from his always laughing, but from being naturally adapted to laugh.").
source(porphyry_property, en, porphyry(isagoge, c(4), edition(owen_1853))).
translator(porphyry_property, en, published(owen_1853)).

text(porphyry_accident, en,
     "Accident is that which is present and absent without the destruction of its subject. It receives a two-fold division, for one kind of it is separable, but the other inseparable, e. g. to sleep is a separable accident, but to be black happens inseparably to a crow and an Ethiopian.").
source(porphyry_accident, en, porphyry(isagoge, c(5), edition(owen_1853))).
translator(porphyry_accident, en, published(owen_1853)).
