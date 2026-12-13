/*  metaphysics/data/theses.pl -- the twenty-four theses approved by the
    Sacred Congregation of Studies (decree "Postquam sanctissimus", 27
    July 1914), in Latin and English.

    Latin: the decree, as printed by Lumbreras (isidore.co; sources/
    24-theses/lumbreras-part2.txt).  Four slips of that page are
    corrected against Hugon's Las XXIV tesis tomistas and the Latin of
    Hugon's Metaphysica (p. 266): "proportionalitatis" (IV, page:
    "proportionalitis"), "accidentibus" (V, "acccidentibus"), "qua esse
    coarctatur" (III, "quae"), and a stray space (VI).

    English: P. Lumbreras, O.P., "The Twenty-Four Fundamental Theses of
    Official Catholic Philosophy", same page, marked
    translator(thesis(N), en, published(lumbreras)).

    thesis(?N, ?Part)  N = 1..24; Part is the heading of the decree as
    Lumbreras prints it (Ontology I-VII, Cosmology VIII-XII, Psychology
    XIII-XXI, Theodicy XXII-XXIV).

    cites/2 gives, for each thesis, the page of Hugon's commentary (Las
    XXIV tesis tomistas, Spanish translation, Buenos Aires: Poblet,
    1940; project files sources/ocr/hugon-24-tesis-tomistas-es.txt) and
    the loci of St Thomas that Lumbreras lists.  What each thesis claims
    is encoded in metaphysics/theses.pl.
*/

:- encoding(utf8).

:- discontiguous thesis/2, text/3, source/3, translator/3, about/2, cites/2.

concept(thesis(N), thesis) :- thesis(N, _).
concept(P, thesis_part)    :- thesis(_, P).

label(thesis(N), la, L) :- thesis(N, _), roman(N, R), format(atom(L), 'Thesis ~w', [R]).
label(thesis(N), en, L) :- thesis(N, _), roman(N, R), format(atom(L), 'Thesis ~w', [R]).

roman(N, R) :-
    nth1(N, ['I','II','III','IV','V','VI','VII','VIII','IX','X','XI','XII',
             'XIII','XIV','XV','XVI','XVII','XVIII','XIX','XX','XXI','XXII',
             'XXIII','XXIV'], R).

%   ---------------------------------------------------------------- I

thesis(1, ontology).
text(thesis(1), la,
     "Potentia et actus ita dividunt ens, ut quidquid est, vel sit actus purus, vel ex potentia et actu tamquam primis atque intrinsecis principiis necessario coalescat.").
source(thesis(1), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(1))).
text(thesis(1), en,
     "Potency and Act so divide being that whatsoever exists either is a Pure Act, or is necessarily composed of Potency and Act, as to its primordial and intrinsic principles.").
source(thesis(1), en, lumbreras(twenty_four_theses, thesis(1))).
translator(thesis(1), en, published(lumbreras)).
about(thesis(1), thesis(1)).
cites(thesis(1), hugon(xxiv_tesis_es, page(7))).

%   ---------------------------------------------------------------- II

thesis(2, ontology).
text(thesis(2), la,
     "Actus, utpote perfectio, non limitatur nisi per potentiam, quae est capacitas perfectionis. Proinde in quo ordine actus est purus, in eodem nonnisi illimitatus et unicus exsistit; ubi vero est finitus ac multiplex, in veram incidit cum potentia compositionem.").
source(thesis(2), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(2))).
text(thesis(2), en,
     "Act, because it is perfection, is not limited except by Potency, which is capacity for perfection. Therefore, in the order in which the Act is pure, it is unlimited and unique; but in that in which it is finite and manifold, it comes into a true composition with Potency.").
source(thesis(2), en, lumbreras(twenty_four_theses, thesis(2))).
translator(thesis(2), en, published(lumbreras)).
about(thesis(2), thesis(2)).
cites(thesis(2), hugon(xxiv_tesis_es, page(10))).

%   ---------------------------------------------------------------- III

thesis(3, ontology).
text(thesis(3), la,
     "Quapropter in absoluta ipsius esse ratione unus subsistit Deus, unus est simplicissimus, cetera cuncta quae ipsum esse participant, naturam habent qua esse coarctatur, ac tamquam distinctis realiter principiis, essentia et esse constant.").
source(thesis(3), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(3))).
text(thesis(3), en,
     "Wherefore, in the exclusive domain of existence itself God alone subsists, He alone is the most simple. Everything else, which participates in existence, has a nature whereby existence is restricted, and is composed of essence and existence as of two really distinct principles.").
source(thesis(3), en, lumbreras(twenty_four_theses, thesis(3))).
translator(thesis(3), en, published(lumbreras)).
about(thesis(3), thesis(3)).
cites(thesis(3), hugon(xxiv_tesis_es, page(12))).

%   ---------------------------------------------------------------- IV

thesis(4, ontology).
text(thesis(4), la,
     "Ens, quod denominatur ab esse, non univoce de Deo ac de creaturis dicitur, nec tamen prorsus aequivoce, sed analogice, analogia tum attributionis tum proportionalitatis.").
source(thesis(4), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(4))).
text(thesis(4), en,
     "Being, which derives its name from existence, is not predicated univocally of God and creatures; nor yet merely equivocally, but analogically, by the analogy both of attribution and of proportionality.").
source(thesis(4), en, lumbreras(twenty_four_theses, thesis(4))).
translator(thesis(4), en, published(lumbreras)).
about(thesis(4), thesis(4)).
cites(thesis(4), hugon(xxiv_tesis_es, page(16))).

%   ---------------------------------------------------------------- V

thesis(5, ontology).
text(thesis(5), la,
     "Est praeterea in omni creatura realis compositio subiecti subsistentis cum formis secundario additis, sive accidentibus: ea vero, nisi esse realiter in essentia distincta reciperetur, intelligi non posset.").
source(thesis(5), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(5))).
text(thesis(5), en,
     "There is, moreover, in every creature a real composition of subsisting subject with forms secondarily added—that is, accidents; but such a composition could not be understood unless the existence were received into a distinct essence.").
source(thesis(5), en, lumbreras(twenty_four_theses, thesis(5))).
translator(thesis(5), en, published(lumbreras)).
about(thesis(5), thesis(5)).
cites(thesis(5), hugon(xxiv_tesis_es, page(18))).

%   ---------------------------------------------------------------- VI

thesis(6, ontology).
text(thesis(6), la,
     "Praeter absoluta accidentia est etiam relativum, sive ad aliquid. Quamvis enim ad aliquid non significet secundum propriam rationem aliquid alicui inhaerens, saepe tamen causam in rebus habet, et ideo realem entitatem distinctam a subiecto.").
source(thesis(6), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(6))).
text(thesis(6), en,
     "Besides the absolute accidents there is also a relative accident, or 'toward something.' For although 'toward something' does not mean, by its own nature, anything inhering in something, frequently, however, it has a cause in things, and, therefore, a real entity distinct from the subject.").
source(thesis(6), en, lumbreras(twenty_four_theses, thesis(6))).
translator(thesis(6), en, published(lumbreras)).
about(thesis(6), thesis(6)).
cites(thesis(6), hugon(xxiv_tesis_es, page(20))).

%   ---------------------------------------------------------------- VII

thesis(7, ontology).
text(thesis(7), la,
     "Creatura spiritualis est in sua essentia omnino simplex. Sed remanet in ea compositio duplex: essentiae cum esse et substantiae cum accidentibus.").
source(thesis(7), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(7))).
text(thesis(7), en,
     "The spiritual creature is as to its essence altogether simple. Yet there remains a twofold composition in it: that, namely, of essence with existence and that of substance with accidents.").
source(thesis(7), en, lumbreras(twenty_four_theses, thesis(7))).
translator(thesis(7), en, published(lumbreras)).
about(thesis(7), thesis(7)).
cites(thesis(7), hugon(xxiv_tesis_es, page(22))).

%   ---------------------------------------------------------------- VIII

thesis(8, cosmology).
text(thesis(8), la,
     "Creatura vero corporalis est quoad ipsam essentiam composita potentia et actu; quae potentia et actus ordinis essentiae, materiae et formae nominibus designantur.").
source(thesis(8), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(8))).
text(thesis(8), en,
     "The corporeal creature, on the contrary, is in its very essence composed of Potency and Act. Such a Potency and Act of the essential order are designated by the names of matter and form.").
source(thesis(8), en, lumbreras(twenty_four_theses, thesis(8))).
translator(thesis(8), en, published(lumbreras)).
about(thesis(8), thesis(8)).
cites(thesis(8), hugon(xxiv_tesis_es, page(34))).

%   ---------------------------------------------------------------- IX

thesis(9, cosmology).
text(thesis(9), la,
     "Earum partium neutra per se esse habet, nec per se producitur vel corrumpitur, nec ponitur in praedicamento nisi reductive ut principium substantiale.").
source(thesis(9), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(9))).
text(thesis(9), en,
     "Neither of those parts has existence, properly speaking; nor is produced or destroyed; nor is placed in a Category except by way of reduction, as a substantial principle.").
source(thesis(9), en, lumbreras(twenty_four_theses, thesis(9))).
translator(thesis(9), en, published(lumbreras)).
about(thesis(9), thesis(9)).
cites(thesis(9), hugon(xxiv_tesis_es, page(38))).

%   ---------------------------------------------------------------- X

thesis(10, cosmology).
text(thesis(10), la,
     "Etsi corpoream naturam extensio in partes integrales consequitur, non tamen idem est corpori esse substantiam et esse quantum. Substantia quippe ratione sui indivisibilis est, non quidem ad modum puncti, sed ad modum eius quod est extra ordinem dimensionis. Quantitas vero, quae extensionem substantiae tribuit, a substantia realiter differt, et est veri nominis accidens.").
source(thesis(10), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(10))).
text(thesis(10), en,
     "Although extension into integral parts follows corporeal nature, it is not, however, the same for a body to be a substance and to be extended. For substance of itself is indivisible; not certainly after the manner of a point, but after the manner of that which is outside the order of dimension. On the other hand, quantity, which makes substance to be extended, really differs from substance, and is a veritable accident.").
source(thesis(10), en, lumbreras(twenty_four_theses, thesis(10))).
translator(thesis(10), en, published(lumbreras)).
about(thesis(10), thesis(10)).
cites(thesis(10), hugon(xxiv_tesis_es, page(41))).

%   ---------------------------------------------------------------- XI

thesis(11, cosmology).
text(thesis(11), la,
     "Quantitate signata materia principium est individuationis, id est, numericae distinctionis, quae in puris spiritibus esse non potest, unius individui ab alio in eadem natura specifica.").
source(thesis(11), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(11))).
text(thesis(11), en,
     "Matter as subjected to quantity is the principle of individuation or numerical distinction—impossible among pure spirits—whereby individuals of the same species are distinct from each other.").
source(thesis(11), en, lumbreras(twenty_four_theses, thesis(11))).
translator(thesis(11), en, published(lumbreras)).
about(thesis(11), thesis(11)).
cites(thesis(11), hugon(xxiv_tesis_es, page(44))).

%   ---------------------------------------------------------------- XII

thesis(12, cosmology).
text(thesis(12), la,
     "Eadem efficitur quantitate ut corpus circumscriptive sit in loco, et in uno tantum loco de quacumque potentia per hunc modum esse possit.").
source(thesis(12), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(12))).
text(thesis(12), en,
     "It is also quantity that makes a body to be circumscriptively in one place and to be incapable, by any means, of such a presence in any other place.").
source(thesis(12), en, lumbreras(twenty_four_theses, thesis(12))).
translator(thesis(12), en, published(lumbreras)).
about(thesis(12), thesis(12)).
cites(thesis(12), hugon(xxiv_tesis_es, page(47))).

%   ---------------------------------------------------------------- XIII

thesis(13, psychology).
text(thesis(13), la,
     "Corpora dividuntur bifariam: quaedam enim sunt viventia, quaedam expertia vitae. In viventibus, ut in eodem subiecto pars movens et pars mota per se habeantur, forma substantialis, animae nomine designata, requirit organicam dispositionem, seu partes heterogeneas.").
source(thesis(13), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(13))).
text(thesis(13), en,
     "Bodies are divided into two classes: some are living, others without life. In living bodies, in order to have intrinsically a moving part and a moved part in the same subject, the substantial form, called the soul, requires an organic disposition, or heterogeneous parts.").
source(thesis(13), en, lumbreras(twenty_four_theses, thesis(13))).
translator(thesis(13), en, published(lumbreras)).
about(thesis(13), thesis(13)).
cites(thesis(13), hugon(xxiv_tesis_es, page(55))).

%   ---------------------------------------------------------------- XIV

thesis(14, psychology).
text(thesis(14), la,
     "Vegetalis et sensilis ordinis animae nequaquam per se subsistunt, nec per se producuntur, sed sunt tantummodo ut principium quo vivens est et vivit, et cum a materia se totis dependeant, corrupto composito, eo ipso per accidens corrumpuntur.").
source(thesis(14), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(14))).
text(thesis(14), en,
     "Souls of the vegetative and sensitive order, properly speaking, do not subsist and are not produced, but merely exist and are produced as a principle whereby the living thing exists and lives. Since they depend entirely on matter, at the dissolution of the compound, they are indirectly destroyed.").
source(thesis(14), en, lumbreras(twenty_four_theses, thesis(14))).
translator(thesis(14), en, published(lumbreras)).
about(thesis(14), thesis(14)).
cites(thesis(14), hugon(xxiv_tesis_es, page(59))).

%   ---------------------------------------------------------------- XV

thesis(15, psychology).
text(thesis(15), la,
     "Contra, per se subsistit anima humana, quae, cum subiecto sufficienter disposito potest infundi, a Deo creatur, et sua natura incorruptibilis est atque immortalis.").
source(thesis(15), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(15))).
text(thesis(15), en,
     "On the contrary, the human soul subsists by itself, and is created by God when it can be infused into a sufficiently disposed subject, and is incorruptible and immortal by nature.").
source(thesis(15), en, lumbreras(twenty_four_theses, thesis(15))).
translator(thesis(15), en, published(lumbreras)).
about(thesis(15), thesis(15)).
cites(thesis(15), hugon(xxiv_tesis_es, page(63))).

%   ---------------------------------------------------------------- XVI

thesis(16, psychology).
text(thesis(16), la,
     "Eadem anima rationalis ita unitur corpori, ut sit eiusdem forma substantialis unica, et per ipsam habet homo ut sit homo et animal et vivens et corpus et substantia et ens. Tribuit igitur anima homini omnem gradum perfectionis essentialem; insuper communicat corpori actum essendi quo ipsa est.").
source(thesis(16), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(16))).
text(thesis(16), en,
     "This same rational soul is so united to the body as to be its single substantial form. By it man is man, and animal, and living, and body, and substance, and being. Soul, therefore, gives man every essential degree of perfection. It communicates to the body, furthermore, the act of existence whereby itself exists.").
source(thesis(16), en, lumbreras(twenty_four_theses, thesis(16))).
translator(thesis(16), en, published(lumbreras)).
about(thesis(16), thesis(16)).
cites(thesis(16), hugon(xxiv_tesis_es, page(69))).

%   ---------------------------------------------------------------- XVII

thesis(17, psychology).
text(thesis(17), la,
     "Duplicis ordinis facultates, organicae et inorganicae, ex anima humana per naturalem resultantiam emanant: priores, ad quas sensus pertinet, in composito subiectantur, posteriores in anima sola. Est igitur intellectus facultas ab organo intrinsece independens.").
source(thesis(17), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(17))).
text(thesis(17), en,
     "Faculties of a twofold order, organic and inorganic, naturally spring from the human soul. The subject of the organic, to which sense belongs, is the compound. The subject of the inorganic is the soul alone. The intellect, then, is a faculty intrinsically independent of any organ.").
source(thesis(17), en, lumbreras(twenty_four_theses, thesis(17))).
translator(thesis(17), en, published(lumbreras)).
about(thesis(17), thesis(17)).
cites(thesis(17), hugon(xxiv_tesis_es, page(75))).

%   ---------------------------------------------------------------- XVIII

thesis(18, psychology).
text(thesis(18), la,
     "Immaterialitatem necessario sequitur intellectualitas, et ita quidem ut secundum gradus elongationis a materia, sint quoque gradus intellectualitatis. Adaequatum intellectionis obiectum est communiter ipsum ens; proprium vero intellectus humani in praesenti statu unionis, quidditatibus abstractis a conditionibus materialibus continetur.").
source(thesis(18), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(18))).
text(thesis(18), en,
     "Intellectuality necessarily follows immateriality, and in such a manner that the degree of intellectuality is in proportion to the remoteness from matter. The adequate object of intellection is being as such; but the proper object of the human intellect, in the present state of union, is restricted to the essences abstracted from material conditions.").
source(thesis(18), en, lumbreras(twenty_four_theses, thesis(18))).
translator(thesis(18), en, published(lumbreras)).
about(thesis(18), thesis(18)).
cites(thesis(18), hugon(xxiv_tesis_es, page(81))).

%   ---------------------------------------------------------------- XIX

thesis(19, psychology).
text(thesis(19), la,
     "Cognitionem ergo accipimus a rebus sensibilibus. Cum autem sensibile non sit intelligibile in actu, praeter intellectum formaliter intelligentem, admittenda est in anima virtus activa, quae species intelligibiles a phantasmatibus abstrahat.").
source(thesis(19), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(19))).
text(thesis(19), en,
     "We, therefore, receive our knowledge from sensible things. But since no sensible thing is actually intelligible, besides the intellect which is properly intelligent we must admit in the soul an active power which abstracts the intelligible forms from the phantasms.").
source(thesis(19), en, lumbreras(twenty_four_theses, thesis(19))).
translator(thesis(19), en, published(lumbreras)).
about(thesis(19), thesis(19)).
cites(thesis(19), hugon(xxiv_tesis_es, page(86))).

%   ---------------------------------------------------------------- XX

thesis(20, psychology).
text(thesis(20), la,
     "Per has species directe universalia cognoscimus; singularia sensu attingimus, tum etiam intellectu per conversionem ad phantasmata; ad cognitionem vero spiritualium per analogiam ascendimus.").
source(thesis(20), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(20))).
text(thesis(20), en,
     "Through these species we directly know the universal; the singular we know by the senses, and also by the intellect through a conversion to the phantasms; we rise by analogy to the knowledge of the spiritual.").
source(thesis(20), en, lumbreras(twenty_four_theses, thesis(20))).
translator(thesis(20), en, published(lumbreras)).
about(thesis(20), thesis(20)).
cites(thesis(20), hugon(xxiv_tesis_es, page(90))).

%   ---------------------------------------------------------------- XXI

thesis(21, psychology).
text(thesis(21), la,
     "Intellectum sequitur, non praecedit, voluntas, quae necessario appetit id quod sibi praesentatur tamquam bonum ex omni parte explens appetitum, sed inter plura bona, quae iudicio mutabili appetenda proponuntur, libere eligit. Sequitur proinde electio iudicium practicum ultimum; at quod sit ultimum, voluntas efficit.").
source(thesis(21), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(21))).
text(thesis(21), en,
     "The will follows, does not precede, the intellect; it necessarily desires that which is offered to it as a good which entirely satisfies the appetite; it freely chooses among several good things that are proposed as desirable by the wavering judgment. Election, then, follows the last practical judgment; still, it is the will which determines it to be the last.").
source(thesis(21), en, lumbreras(twenty_four_theses, thesis(21))).
translator(thesis(21), en, published(lumbreras)).
about(thesis(21), thesis(21)).
cites(thesis(21), hugon(xxiv_tesis_es, page(94))).

%   ---------------------------------------------------------------- XXII

thesis(22, theodicy).
text(thesis(22), la,
     "Deum esse neque immediata intuitione percipimus, neque a priori demonstramus, sed utique a posteriori, hoc est, per ea quae facta sunt, ducto argumento ab effectibus ad causam: videlicet, a rebus quae moventur ad sui motus principium et primum motorem immobilem; a processu rerum mundanarum e causis inter se subordinatis, ad primam causam incausatam; a corruptibilibus quae aequaliter se habent ad esse et non esse, ad ens absolute necessarium; ab iis quae secundum minoratas perfectiones essendi, vivendi, intelligendi, plus et minus sunt, vivunt, intelligunt, ad eum qui est maxime intelligens, maxime vivens, maxime ens; denique, ab ordine universi ad intellectum separatum qui res ordinavit, disposuit, et dirigit ad finem.").
source(thesis(22), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(22))).
text(thesis(22), en,
     "That God exists we do not know by immediate intuition, nor do we demonstrate it a priori, but certainly a posteriori, that is, by things which are made, arguing from effect to cause. Namely, from things, which are in movement and cannot be the adequate principle of their motion, to the first mover immovable; from the procession of worldly things from causes, which are subordinated to each other, to the first uncaused cause; from corruptible things, which are indifferent alike to being and non-being, to the absolutely necessary being; from things, which, according to their limited perfection of existence, life, intelligence, are more or less perfect in their being, their life, their intelligence, to Him who is intelligent, living, and being in the highest degree; finally, from the order, which exists in the universe, to the existence of a separate intelligence which ordained, disposed, and directs things to their end.").
source(thesis(22), en, lumbreras(twenty_four_theses, thesis(22))).
translator(thesis(22), en, published(lumbreras)).
about(thesis(22), thesis(22)).
cites(thesis(22), hugon(xxiv_tesis_es, page(101))).

%   ---------------------------------------------------------------- XXIII

thesis(23, theodicy).
text(thesis(23), la,
     "Divina Essentia, per hoc quod exercitae actualitati ipsius esse identificatur, seu per hoc quod est ipsum Esse subsistens, in sua veluti metaphysica ratione bene nobis constituta proponitur, et per hoc idem rationem nobis exhibet suae infinitatis in perfectione.").
source(thesis(23), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(23))).
text(thesis(23), en,
     "The Divine Essence is well proposed to us as constituted in its metaphysical concept by its identity with the exercised actuality of its existence, or, in other terms, as the very subsisting being; and by the same token it exhibits to us the reason of its infinity in perfection.").
source(thesis(23), en, lumbreras(twenty_four_theses, thesis(23))).
translator(thesis(23), en, published(lumbreras)).
about(thesis(23), thesis(23)).
cites(thesis(23), hugon(xxiv_tesis_es, page(117))).

%   ---------------------------------------------------------------- XXIV

thesis(24, theodicy).
text(thesis(24), la,
     "Ipsa igitur puritate sui esse, a finitis omnibus rebus secernitur Deus. Inde infertur primo, mundum nonnisi per creationem a Deo procedere potuisse; deinde virtutem creativam, qua per se primo attingitur ens in quantum ens, nec miraculose ulli finitae naturae esse communicabilem; nullum denique creatum agens in esse cuiuscumque effectus influere, nisi motione accepta a prima causa.").
source(thesis(24), la, decree(congregation_of_studies, date(1914, 7, 27), thesis(24))).
text(thesis(24), en,
     "By the very purity of His being God is, therefore, distinguished from all finite beings. Hence, in the first place, it is inferred that the world could not have proceeded from God except through creation; secondly, that the creative power, which directly 'affects being as being,' cannot be communicated, even miraculously, to any finite nature; and, finally, that no created agent exercises any influence on the being of any effect except through a motion received from the first cause.").
source(thesis(24), en, lumbreras(twenty_four_theses, thesis(24))).
translator(thesis(24), en, published(lumbreras)).
about(thesis(24), thesis(24)).
cites(thesis(24), hugon(xxiv_tesis_es, page(167))).

%   ----------------------------------------------------------------
%   The loci of St Thomas that Lumbreras lists under each thesis.  One
%   is corrected: under Thesis III he gives "Contra Gentiles, lib. 1 cap.
%   38 et cap. 52 et cap. 53 et cap. 54", but CG I c.38 is "Quod Deus est
%   ipsa bonitas"; the chapters on the composition of esse and quod est
%   in created substances are CG II cc. 52-54 (sources/aquinas/
%   ContraGentiles2.htm), which is what is cited here.  Likewise under
%   Thesis XIX "lib. 1 cap. 76 ff." is read as CG II cc. 76 ff., the
%   chapters on the agent intellect.  "Sententia De anima, a. N" is the
%   disputed question De anima (qd_de_anima), which has articles.

cites(thesis(1),  aquinas(summa_theologiae, part(1), q(77), a(1))).
cites(thesis(1),  aquinas(in_metaph, book(7), lect(1))).
cites(thesis(1),  aquinas(in_metaph, book(9), lect(1))).
cites(thesis(1),  aquinas(in_metaph, book(9), lect(9))).
cites(thesis(2),  aquinas(summa_theologiae, part(1), q(7), a(1))).
cites(thesis(2),  aquinas(summa_theologiae, part(1), q(7), a(2))).
cites(thesis(2),  aquinas(contra_gentiles, book(1), c(43))).
cites(thesis(2),  aquinas(in_sent, book(1), d(43), q(2))).
cites(thesis(3),  aquinas(summa_theologiae, part(1), q(50), a(2), ad(3))).
cites(thesis(3),  aquinas(contra_gentiles, book(2), c(52))).
cites(thesis(3),  aquinas(contra_gentiles, book(2), c(53))).
cites(thesis(3),  aquinas(contra_gentiles, book(2), c(54))).
cites(thesis(3),  aquinas(in_sent, book(1), d(19), q(2), a(2))).
cites(thesis(3),  aquinas(de_ente, c(5))).
cites(thesis(3),  aquinas(de_spiritualibus_creaturis, a(1))).
cites(thesis(3),  aquinas(de_veritate, q(27), a(1), ad(8))).
cites(thesis(4),  aquinas(summa_theologiae, part(1), q(13), a(5))).
cites(thesis(4),  aquinas(contra_gentiles, book(1), c(32))).
cites(thesis(4),  aquinas(contra_gentiles, book(1), c(33))).
cites(thesis(4),  aquinas(contra_gentiles, book(1), c(34))).
cites(thesis(4),  aquinas(de_potentia, q(7), a(7))).
cites(thesis(5),  aquinas(summa_theologiae, part(1), q(3), a(6))).
cites(thesis(5),  aquinas(contra_gentiles, book(1), c(23))).
cites(thesis(5),  aquinas(contra_gentiles, book(2), c(52))).
cites(thesis(5),  aquinas(de_ente, c(5))).
cites(thesis(6),  aquinas(summa_theologiae, part(1), q(28), a(1))).
cites(thesis(7),  aquinas(summa_theologiae, part(1), q(50), a(1))).
cites(thesis(7),  aquinas(summa_theologiae, part(1), q(50), a(2))).
cites(thesis(7),  aquinas(de_spiritualibus_creaturis, a(1))).
cites(thesis(8),  aquinas(de_spiritualibus_creaturis, a(1))).
cites(thesis(9),  aquinas(summa_theologiae, part(1), q(45), a(4))).
cites(thesis(9),  aquinas(de_potentia, q(3), a(5), ad(3))).
cites(thesis(10), aquinas(contra_gentiles, book(4), c(65))).
cites(thesis(10), aquinas(in_sent, book(1), d(37), q(2), a(1), ad(3))).
cites(thesis(10), aquinas(in_sent, book(2), d(30), q(2), a(1))).
cites(thesis(11), aquinas(contra_gentiles, book(2), c(92))).
cites(thesis(11), aquinas(contra_gentiles, book(2), c(93))).
cites(thesis(11), aquinas(summa_theologiae, part(1), q(50), a(4))).
cites(thesis(11), aquinas(de_ente, c(2))).
cites(thesis(12), aquinas(summa_theologiae, part(3), q(75))).
cites(thesis(12), aquinas(in_sent, book(4), d(10), q(1), a(3))).
cites(thesis(13), aquinas(summa_theologiae, part(1), q(18), a(1))).
cites(thesis(13), aquinas(summa_theologiae, part(1), q(18), a(2))).
cites(thesis(13), aquinas(summa_theologiae, part(1), q(75), a(1))).
cites(thesis(13), aquinas(contra_gentiles, book(1), c(97))).
cites(thesis(14), aquinas(summa_theologiae, part(1), q(75), a(3))).
cites(thesis(14), aquinas(summa_theologiae, part(1), q(90), a(2))).
cites(thesis(14), aquinas(contra_gentiles, book(2), c(80))).
cites(thesis(14), aquinas(contra_gentiles, book(2), c(82))).
cites(thesis(15), aquinas(summa_theologiae, part(1), q(75), a(2))).
cites(thesis(15), aquinas(summa_theologiae, part(1), q(90))).
cites(thesis(15), aquinas(summa_theologiae, part(1), q(118))).
cites(thesis(15), aquinas(contra_gentiles, book(2), c(83))).
cites(thesis(15), aquinas(de_potentia, q(3), a(2))).
cites(thesis(15), aquinas(qd_de_anima, a(14))).
cites(thesis(16), aquinas(summa_theologiae, part(1), q(76))).
cites(thesis(16), aquinas(contra_gentiles, book(2), c(56))).
cites(thesis(16), aquinas(contra_gentiles, book(2), cc(68, 71))).
cites(thesis(16), aquinas(qd_de_anima, a(1))).
cites(thesis(16), aquinas(de_spiritualibus_creaturis, a(3))).
cites(thesis(17), aquinas(summa_theologiae, part(1), q(77))).
cites(thesis(17), aquinas(summa_theologiae, part(1), q(78))).
cites(thesis(17), aquinas(summa_theologiae, part(1), q(79))).
cites(thesis(17), aquinas(contra_gentiles, book(2), c(72))).
cites(thesis(17), aquinas(qd_de_anima, a(12))).
cites(thesis(17), aquinas(de_spiritualibus_creaturis, a(11))).
cites(thesis(18), aquinas(summa_theologiae, part(1), q(14), a(1))).
cites(thesis(18), aquinas(summa_theologiae, part(1), q(89), a(1))).
cites(thesis(18), aquinas(summa_theologiae, part(1), q(89), a(2))).
cites(thesis(18), aquinas(contra_gentiles, book(1), c(59))).
cites(thesis(18), aquinas(contra_gentiles, book(1), c(72))).
cites(thesis(18), aquinas(contra_gentiles, book(4), c(2))).
cites(thesis(19), aquinas(summa_theologiae, part(1), q(79), a(3))).
cites(thesis(19), aquinas(summa_theologiae, part(1), q(79), a(4))).
cites(thesis(19), aquinas(summa_theologiae, part(1), q(85), a(6))).
cites(thesis(19), aquinas(summa_theologiae, part(1), q(85), a(7))).
cites(thesis(19), aquinas(contra_gentiles, book(2), c(76))).
cites(thesis(19), aquinas(de_spiritualibus_creaturis, a(10))).
cites(thesis(20), aquinas(summa_theologiae, part(1), q(85))).
cites(thesis(20), aquinas(summa_theologiae, part(1), q(86))).
cites(thesis(20), aquinas(summa_theologiae, part(1), q(87))).
cites(thesis(20), aquinas(summa_theologiae, part(1), q(88))).
cites(thesis(21), aquinas(summa_theologiae, part(1), q(82))).
cites(thesis(21), aquinas(summa_theologiae, part(1), q(83))).
cites(thesis(21), aquinas(contra_gentiles, book(2), c(72))).
cites(thesis(21), aquinas(de_veritate, q(22), a(5))).
cites(thesis(21), aquinas(de_malo, q(11))).
cites(thesis(22), aquinas(summa_theologiae, part(1), q(2))).
cites(thesis(22), aquinas(contra_gentiles, book(1), c(12))).
cites(thesis(22), aquinas(contra_gentiles, book(1), c(31))).
cites(thesis(22), aquinas(contra_gentiles, book(3), c(10))).
cites(thesis(22), aquinas(contra_gentiles, book(3), c(11))).
cites(thesis(22), aquinas(de_veritate, q(1))).
cites(thesis(22), aquinas(de_veritate, q(10))).
cites(thesis(22), aquinas(de_potentia, q(4))).
cites(thesis(22), aquinas(de_potentia, q(7))).
cites(thesis(23), aquinas(summa_theologiae, part(1), q(4), a(2))).
cites(thesis(23), aquinas(summa_theologiae, part(1), q(13), a(11))).
cites(thesis(23), aquinas(in_sent, book(1), d(8), q(1))).
cites(thesis(24), aquinas(summa_theologiae, part(1), q(44))).
cites(thesis(24), aquinas(summa_theologiae, part(1), q(45))).
cites(thesis(24), aquinas(summa_theologiae, part(1), q(105))).
cites(thesis(24), aquinas(contra_gentiles, book(2), cc(6, 15))).
cites(thesis(24), aquinas(contra_gentiles, book(3), cc(6, 9))).
cites(thesis(24), aquinas(contra_gentiles, book(4), c(44))).
cites(thesis(24), aquinas(de_potentia, q(3), a(7))).
