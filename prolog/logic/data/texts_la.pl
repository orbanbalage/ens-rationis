/*  logic/data/texts_la.pl -- Latin passages the Logic is encoded from.

    Hugon is quoted from the isidore.co text of the Logica (Calibre 3157,
    sources/ocr/hugon/1-logica.calibre-3157.txt), checked against the
    archive.org scan HugonILogica.  OCR slips are corrected silently
    (ligatures, broken letters); the spelling is Hugon's (j, ae).  Pages
    are those of the 1902 edition.

    Aristotle is quoted from the Latin of Bekker's Aristotelis Opera
    vol. III (Berlin 1831; sources/ocr/aristotle/bekker-vol3-latin...),
    Porphyry from Boethius' translation as printed by Busse (CAG IV.1;
    sources/ocr/porphyry/isagoge-latin-boethius.perseus-...), Aquinas's
    In Peri Hermeneias from the isidore.co edition
    (sources/aquinas/PeriHermeneias.htm).

    about(Passage, Concept) links each passage to what it grounds.
*/

:- encoding(utf8).

:- discontiguous text/3, source/3, about/2.

%   ---------------------------------------------------------------- Hugon

text(hugon_supreme_genus, la,
     "Genus supremum illud est quod nullum habet supra se genus, nullumve conceptum qui possit praedicari de ipso univoce. Hujusmodi est substantia, quae nullum supponit genus cujus sit species. Habet quidem supra se conceptum entis, sed ens non praedicatur univoce de suis inferioribus.").
source(hugon_supreme_genus, la, hugon(logica, loc(minor, tr(1), q(1), a(6)), page(67))).
about(hugon_supreme_genus, rank(supreme)).
about(hugon_supreme_genus, porphyrian_tree).

text(hugon_proper_proportionality, la,
     "Propria est cum ratio nomine significata invenitur in utroque analogato formaliter et vere, licet non eadem simpliciter ratione, sicut ens invenitur proprie in substantia et accidente.").
source(hugon_proper_proportionality, la, hugon(logica, loc(minor, tr(1), q(1), a(3)), page(47))).
about(hugon_proper_proportionality, proper_proportionality).

text(hugon_categories_derivation, la,
     "Omnis res quae existit vel ex natura sua habet ut possit in seipsa existere, vel ex natura sua exigit ut in alio sustentetur; non datur medium. Si potest existere in seipsa est substantia; si autem indiget sustentari in alio, est accidens. ... Quod existit in alio vel est pure absolutum vel pure relativum, vel medio modo se habet, nempe est absolutum cum ordine ad aliquid extrinsecum. ... Si est aliquid absolutum, convenit substantiae vel ratione materiae, et dicitur quantitas, vel ratione formae, et dicitur qualitas. Si autem est pure relativum, dicitur relatio. Si demum est absolutum connotans aliquid extrinsecum, vel connotat illud tanquam principium activum a quo profluit, et est actio, vel tanquam principium passivum in quo recipitur, et est passio; vel tanquam mensuram in loco, et quidem vel in loco absolute, et est ubi, vel secundum dispositionem partium in loco, et est situs; aut respicit extrinsecum tanquam mensuram temporis, et est quando, vel tanquam ornamentum et tegumentum corporis, et est habitus.").
source(hugon_categories_derivation, la, hugon(logica, loc(minor, tr(1), q(1), a(7)), page(74))).
about(hugon_categories_derivation, substance).

text(hugon_categories_verse, la,
     "Arbor sex servos ardore refrigerat ustos; ruri cras stabo, sed tunicatus ero.").
source(hugon_categories_verse, la, hugon(logica, loc(minor, tr(1), q(1), a(7)), page(75))).
about(hugon_categories_verse, substance).

text(hugon_per_se_first_mode, la,
     "Primus modus praedicandi per se est, cum praedicatum est definitio vel pars definitionis subjecti. Unde duplex est: primus modus praedicandi per se primo, quum praedicatum est tota definitio subjecti et cum eo convertitur: homo est rationalis. Omne rationale est homo. Primus modus praedicandi per se secundo, quando praedicatum est pars tantum definitionis nec convertitur cum subjecto: homo est animal.").
source(hugon_per_se_first_mode, la, hugon(logica, loc(minor, tr(2), q(2), a(2)), page(132))).
about(hugon_per_se_first_mode, per_se(first_mode_primo)).
about(hugon_per_se_first_mode, per_se(first_mode_secundo)).

text(hugon_matter, la,
     "Si praedicatum per se inest subjecto, dicitur propositio in materia necessaria vel naturali; si praedicatum per se repugnat subjecto dicitur enuntiatio in materia impossibili sive remota; si medio modo se habet, nec per se repugnet, nec per se insit, dicitur enuntiatio in materia possibili vel contingenti.").
source(hugon_matter, la, hugon(logica, loc(minor, tr(2), q(2), a(2)), page(131))).
about(hugon_matter, matter(necessary)).
about(hugon_matter, matter(contingent)).
about(hugon_matter, matter(remote)).

text(hugon_indefinite, la,
     "In materia necessaria subjectum supponit distributive, in materia vero contingenti supponit particulariter. ... Circulus est rotundus, aequivalet: omnis circulus est rotundus. ... Circulus est ferreus, importat solum: aliquis circulus est ferreus.").
source(hugon_indefinite, la, hugon(logica, loc(minor, tr(2), q(2), a(2)), page(133))).
about(hugon_indefinite, quantity(indefinite)).

text(aquinas_indefinite_by_matter, la,
     "Utuntur autem quandoque philosophi indefinitis negativis pro universalibus in his, quae per se removentur ab universalibus; sicut et utuntur indefinitis affirmativis pro universalibus in his, quae per se de universalibus praedicantur.").
source(aquinas_indefinite_by_matter, la, aquinas(in_periherm, book(1), lect(11), n(9))).
about(aquinas_indefinite_by_matter, quantity(indefinite)).
about(aquinas_indefinite_by_matter, matter(remote)).

text(aquinas_matter, la,
     "Si vero praedicatum per se repugnet subiecto quasi excludens rationem ipsius, dicetur enunciatio esse in materia impossibili sive remota; ut cum dicitur, homo est asinus.").
source(aquinas_matter, la, aquinas(in_periherm, book(1), lect(13))).
about(aquinas_matter, matter(remote)).

text(hugon_contradiction_def, la,
     "Oppositio contradictoria est inter duas propositiones de eodem subjecto et praedicato quarum una est generalis, altera particularis, una affirmativa, altera negativa; vel inter duas singulares, quarum una est affirmativa, altera negativa: Petrus currit, Petrus non currit.").
source(hugon_contradiction_def, la, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(153))).
about(hugon_contradiction_def, opposition(contradictory)).

text(hugon_letters_verse, la,
     "Asserit A, negat E; verum generaliter ambo. Asserit I, negat O; sed particulariter ambo.").
source(hugon_letters_verse, la, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(154))).
about(hugon_letters_verse, form(a)).

text(hugon_law_contradictories, la,
     "Contradictoriae in nulla materia possunt esse simul verae vel simul falsae.").
source(hugon_law_contradictories, la, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(155))).
about(hugon_law_contradictories, opposition(contradictory)).

text(hugon_law_contraries, la,
     "Contrariae in nulla materia possunt esse simul verae; falsae vero simul esse possunt in materia contingente, non autem in materia necessaria.").
source(hugon_law_contraries, la, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(155))).
about(hugon_law_contraries, opposition(contrary)).

text(hugon_law_subcontraries, la,
     "Subcontrariae in nulla materia possunt esse simul falsae; verae autem simul esse possunt in materia contingenti, non tamen in materia necessaria.").
source(hugon_law_subcontraries, la, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(155))).
about(hugon_law_subcontraries, opposition(subcontrary)).

text(hugon_law_subalterns, la,
     "In materia necessaria, si subalternans est vera, vera erit subalternata; si falsa subalternans, falsa subalternata; in materia autem contingenti potest esse subalternans falsa, subalternata vera.").
source(hugon_law_subalterns, la, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(156))).
about(hugon_law_subalterns, opposition(subaltern)).

text(hugon_modals, la,
     "Necessarium aequivalet termino universali affirmativo, impossibile termino negativo universali. Unde necessarium et impossibile opponuntur contrarie. Possibile aequivalet termino particulari affirmativo, unde impossibile et possibile opponuntur contradictorie; contingens aequivalet termino particulari negativo, unde necessarium et contingens opponuntur contradictorie.").
source(hugon_modals, la, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(156))).
about(hugon_modals, mode(necessary)).

text(hugon_conversion_verse, la,
     "fEcI simpliciter convertitur; EvA per accid.; AstO per contrap.; sic fit conversio tota.").
source(hugon_conversion_verse, la, hugon(logica, loc(minor, tr(2), q(3), a(2)), page(159))).
about(hugon_conversion_verse, conversion(simple)).

text(hugon_equipollence_verse, la,
     "Prae contradic., post contra., prae postque subaltern.").
source(hugon_equipollence_verse, la, hugon(logica, loc(minor, tr(2), q(3), a(3)), page(162))).
about(hugon_equipollence_verse, equipollence).

text(hugon_equipollence_signs, la,
     "Non omnis, quidam non; omnis non quasi nullus. Non nullus, quidam; nullus non, valet omnis. Non aliquis, nullus; non quidam non, valet omnis. Non alter, neuter; neuter non, praestat uterque.").
source(hugon_equipollence_signs, la, hugon(logica, loc(minor, tr(2), q(3), a(3)), page(162))).
about(hugon_equipollence_signs, equipollence).

text(hugon_syllogism_rules, la,
     "Terminus esto triplex: major, mediusque, minorque. Latius hos quam praemissae conclusio non vult. Nequaquam medium capiat conclusio fas est. Aut semel aut iterum medius generaliter esto. Utraque si praemissa neget, nil inde sequetur. Ambae affirmantes nequeunt generare negantem. Nil sequitur geminis ex particularibus unquam. Pejorem sequitur semper conclusio partem.").
source(hugon_syllogism_rules, la, hugon(logica, loc(minor, tr(3), q(1), a(3)), page(178))).
about(hugon_syllogism_rules, rule(three_terms)).

text(hugon_figures_verse, la,
     "Sub prae prima, sed altera bis prae, tertia bis sub.").
source(hugon_figures_verse, la, hugon(logica, loc(minor, tr(3), q(1), a(4)), page(181))).
about(hugon_figures_verse, figure(first)).

text(hugon_galenic_moods_verse, la,
     "Barbara, Celarent, Darii, Ferio; Bamalipton, Camentes, Dimatis, Fresapno, Fresisonorum. Cesare, Camestres, Festino, Baroco. Darapti, Felapton, Disamis, Datisi, Bocardo, Ferison.").
source(hugon_galenic_moods_verse, la, hugon(logica, loc(minor, tr(3), q(1), a(5)), page(189))).
about(hugon_galenic_moods_verse, system(galenic)).

text(hugon_scholastic_moods_verse, la,
     "Barbara, Celarent, Darii, Ferio; Baralipton, Celantes, Dabitis, Fapesmo, Frisesomorum. Cesare, Camestres, Festino, Baroco. Darapti, Felapton, Disamis, Datisi, Bocardo, Ferison.").
source(hugon_scholastic_moods_verse, la, hugon(logica, loc(minor, tr(3), q(1), a(5)), page(190))).
about(hugon_scholastic_moods_verse, system(scholastic)).

text(hugon_reduction_verse, la,
     "S vult simpliciter verti, P vero per accid., M vult transponi, C per impossibile duci.").
source(hugon_reduction_verse, la, hugon(logica, loc(minor, tr(3), q(1), a(6)), page(195))).
about(hugon_reduction_verse, reduction(direct)).

text(hugon_febiferaxis, la,
     "Febiferaxis obit terras spheramque quotannis.").
source(hugon_febiferaxis, la, hugon(logica, loc(minor, tr(3), q(1), a(6)), page(199))).
about(hugon_febiferaxis, reduction(per_impossibile)).

text(hugon_conditional, la,
     "In prima figura legitimus modus est ponens et conclusio affirmativa, vi regulae: affirmata conditione affirmatur conditionatum. In secunda figura legitimus modus est tollens et conclusio negativa, vi regulae: negato conditionato, negatur conditio.").
source(hugon_conditional, la, hugon(logica, loc(minor, tr(3), q(2), a(2)), page(209))).
about(hugon_conditional, hypothetical(conditional)).

text(hugon_conjunctive, la,
     "Secundus modus tollendo-ponens, cum negatur unum in minori ut ponatur aliud in conclusione. Hic modus per se non valet, quia duo contraria possunt esse simul falsa.").
source(hugon_conjunctive, la, hugon(logica, loc(minor, tr(3), q(2), a(2)), page(210))).
about(hugon_conjunctive, hypothetical(conjunctive)).

%   ------------------------------------------------------------ Aristotle

text(aristotle_syllogism_def, la,
     "syllogismus autem est oratio, in qua quibusdam positis aliud quiddam diversum ab his quae posita sunt, necessario accidit eo quod haec sunt.").
source(aristotle_syllogism_def, la, aristotle(prior_analytics, bekker('24b18-20'), edition(bekker_latin_1831))).
about(aristotle_syllogism_def, syllogism).

text(aristotle_dictum_de_omni, la,
     "in toto autem altero alterum esse, et alterum alteri omni attribui, idem est. dicimus autem omni attribui, quando nihil subiecti accipere licet, de quo alterum non dicatur; ac nulli attribui eodem modo.").
source(aristotle_dictum_de_omni, la, aristotle(prior_analytics, bekker('24b26-30'), edition(bekker_latin_1831))).
about(aristotle_dictum_de_omni, dictum_de_omni).
about(aristotle_dictum_de_omni, dictum_de_nullo).

text(aristotle_opposition, la,
     "dico igitur affirmationem negationi opponi contradictorie, id est eam quae rem universalem significat universaliter, ei quae eandem significat non esse universaliter accipiendam; ut omnis homo est albus — non omnis homo est albus, nullus homo est albus — est quidam homo albus. contrarie autem rei universae affirmationem et rei universae negationem, ut omnis homo est albus — nullus homo est albus, omnis homo est iustus — nullus homo est iustus. iccirco hae non possunt esse simul verae.").
source(aristotle_opposition, la, aristotle(de_interpretatione, bekker('17b16-23'), edition(bekker_latin_1831))).
about(aristotle_opposition, square_of_opposition).

%   ------------------------------------------------------------- Porphyry

text(porphyry_genus, la,
     "genus esse dicentes, quod de pluribus et differentibus specie in eo quod quid sit praedicatur, ut animal.").
source(porphyry_genus, la, porphyry(isagoge, c(2), translation(boethius), busse_page(27))).
about(porphyry_genus, predicable(genus)).

text(porphyry_species, la,
     "species est, quod ponitur sub genere et de quo genus in eo quod quid sit praedicatur. amplius autem sic quoque: species est, quod de pluribus et differentibus numero in eo quod quid sit praedicatur.").
source(porphyry_species, la, porphyry(isagoge, c(2), translation(boethius), busse_page(29))).
about(porphyry_species, predicable(species)).

text(porphyry_difference, la,
     "differentia est, quod de pluribus et differentibus specie in eo quod quale sit praedicatur; rationale enim et mortale de homine praedicatum in eo quod quale quiddam est homo dicitur, sed non in eo quod quid est.").
source(porphyry_difference, la, porphyry(isagoge, c(3), translation(boethius), busse_page(37))).
about(porphyry_difference, predicable(difference)).

text(porphyry_property, la,
     "quartum vero, in quo concurrit et soli et omni et semper, quemadmodum homini esse risibile; nam etsi semper non rideat, risibile tamen dicitur, non quod iam rideat, sed quod aptus natus sit.").
source(porphyry_property, la, porphyry(isagoge, c(4), translation(boethius), busse_page(39))).
about(porphyry_property, predicable(property)).

text(porphyry_accident, la,
     "Accidens vero est, quod adest et abest praeter subiecti corruptionem. dividitur autem in duo, in separabile et in inseparabile. nam dormire separabile accidens est, nigrum vero esse inseparabiliter corvo et Aethiopi accidit.").
source(porphyry_accident, la, porphyry(isagoge, c(5), translation(boethius), busse_page(39))).
about(porphyry_accident, predicable(accident)).
