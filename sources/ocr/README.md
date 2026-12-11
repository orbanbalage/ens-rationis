# Raw OCR texts

Downloaded as-is: archive.org `_djvu.txt` full text (`.ia-*` files), or text
extracted from isidore.co Calibre books (`.calibre-<book_id>` files). Do not edit these files;
cleaned text goes to `texts/la/` and `texts/en/`.

| File | archive.org item |
|---|---|
| `hugon/1-logica.ia-HugonILogica.txt` | HugonILogica |
| `hugon/1-logica.ia-4-metaphysica-hugon.txt` | 4.-metaphysica-hugon (second scan) |
| `hugon/2-cosmologia.ia-HugonII.txt` | HugonIIPhilosophiaNaturalisCosmologa |
| `hugon/2-cosmologia.ia-4-metaphysica-hugon.txt` | 4.-metaphysica-hugon |
| `hugon/3-biologia-psychologia.ia-HugonIII.txt` | HugonIIIPhilosophiaNaturalisBiologiaEtPsychologia |
| `hugon/3-biologia-psychologia.ia-4-metaphysica-hugon.txt` | 4.-metaphysica-hugon |
| `hugon/4-6-metaphysica.ia-HugonIVVI.txt` | HugonIVVIMetaphysica |
| `hugon/4-6-metaphysica.ia-4-metaphysica-hugon.txt` | 4.-metaphysica-hugon |
| `glenn/dialectics.ia-dialectics0000unse.txt` | dialectics0000unse (Glenn, *Dialectics*, 7th ed. 1938) |

isidore.co Calibre books (https://isidore.co/calibre, downloaded 2026-12-05).
PDF text layers were extracted with `pdftotext -layout`; Glenn books use the
library's `pdf_ocr` format; the EPUB was converted with `pandoc -t plain`.
Book 5637 has no text layer, so it was OCR'd here with Tesseract (`-l lat`, 300 dpi).

| File | Calibre book_id | Work |
|---|---|---|
| `hugon/1-logica.calibre-3157.txt` | 3157 | Hugon, *Cursus* I: Logica |
| `hugon/2-cosmologia.calibre-3150.txt` | 3150 | Hugon, *Cursus* II: Cosmologia |
| `hugon/3-biologia-psychologia.calibre-3148.txt` | 3148 | Hugon, *Cursus* III: Biologia et Psychologia |
| `hugon/4-6-metaphysica.calibre-5637.txt` | 5637 | Hugon, *Cursus*: Metaphysica (Tesseract OCR) |
| `glenn/dialectics.calibre-9238.txt` | 9238 | Glenn, *Dialectics* |
| `glenn/criteriology.calibre-9234.txt` | 9234 | Glenn, *Criteriology* |
| `glenn/ontology.calibre-9229.txt` | 9229 | Glenn, *Ontology* |
| `glenn/cosmology.calibre-7657.txt` | 7657 | Glenn, *Cosmology* |
| `grenier/thomistic-philosophy-1-4.calibre-7222.txt` | 7222 | Grenier, *Thomistic Philosophy* vols. 1-4 (tr. Hanley) |
| `poinsot/outlines-of-formal-logic.calibre-5156.txt` | 5156 | John of St. Thomas, *Outlines of Formal Logic* (tr. Wade), from EPUB |
| `peter-of-spain/summulae-logicales-dinneen.calibre-5830.txt` | 5830 | Peter of Spain, *Language in Dispute: The Summulae Logicales* (tr. Dinneen) |

Aristotle, Porphyry and Boethius (archive.org `_djvu.txt`, downloaded 2026-12-06):

| File | archive.org item | Contents |
|---|---|---|
| `aristotle/opera-latine-bekker-vol3.ia-aristotelisopera03arisrich.txt` | aristotelisopera03arisrich | Berlin Academy *Aristotelis opera* (Bekker, 1831) vol. III: Renaissance Latin translations of all the works (Organon by Pacius) |
| `aristotle/organon-owen-1.ia-theorganon01arisuoft.txt` | theorganon01arisuoft | Owen, *The Organon* vol. 1 (1889): Porphyry's *Isagoge*, *Categories*, *De Interpretatione*, *Prior* and *Posterior Analytics* |
| `aristotle/organon-owen-2.ia-organonorlogica02aris.txt` | organonorlogica02aris | Owen, *The Organon* vol. 2 (1908): *Topics*, *Sophistical Elenchi* |
| `boethius/pl64-opera-2.ia-patrologiaecursu0064mign.txt` | patrologiaecursu0064mign | Migne PL 64 (Boethius II): his Latin *Isagoge* inside the commentaries on Porphyry, commentaries on the *Categories* and *De Interpretatione*, *De Trinitate* |
| `porphyry/cag-4-1-busse.ia-p1porphyriiisago04porp.txt` | p1porphyriiisago04porp | Busse, *Commentaria in Aristotelem Graeca* IV.1 (Berlin 1887): Porphyry's *Isagoge* (Greek, from line 4099), Boethius' Latin translation, and Porphyry's commentary on the *Categories* |

Porphyry's *Isagoge* from the Munich Digital Library scan of the same Busse
volume (bsb11537062), OCR'd here with Tesseract (`grc+lat`, 300 dpi), with
`[PDF page N]` markers:

| File | Contents |
|---|---|
| `porphyry/isagoge-greek-busse.bsb11537062.txt` | Greek text, Busse pp. 1–22 (PDF pp. 62–83) |
| `porphyry/isagoge-latin-boethius-busse.bsb11537062.txt` | Boethius' Latin translation as printed by Busse, pp. 25–51 (PDF pp. 84–113) |

The Greek OCR in both copies is noisy (κ often read as χ, accents lost, stray
lines from the apparatus). Use the Perseus texts below instead.

Clean digital texts of the same Busse edition from Perseus / Open Greek and
Latin (https://atlas.perseus.tufts.edu, TEI XML as downloaded plus a plain-text
conversion with `[p. N]` Busse pages and `[N]` line numbers):

| File | CTS URN | Contents |
|---|---|---|
| `porphyry/isagoge-greek.perseus-tlg2034.tlg006.opp-grc1.{xml,txt}` | urn:cts:greekLit:tlg2034.tlg006.opp-grc1 | *Isagoge*, Greek, Busse pp. 1–22 |
| `porphyry/isagoge-latin-boethius.perseus-tlg2034.tlg006.opp-lat1.{xml,txt}` | urn:cts:greekLit:tlg2034.tlg006.opp-lat1 | Boethius' Latin translation, Busse pp. 23–51 |
| `porphyry/in-categorias-greek.perseus-tlg2034.tlg007.opp-grc1.{xml,txt}` | urn:cts:greekLit:tlg2034.tlg007.opp-grc1:3 | Porphyry's question-and-answer commentary on the *Categories*, Busse pp. 53ff. |

English from Tertullian.org's Early Church Fathers collection at ccel.org
(Roger Pearse's transcriptions, saved as HTML):

| File | Contents |
|---|---|
| `porphyry/isagoge-english-owen.ccel.htm` | *Isagoge*, Owen's translation (1853), the same as in `aristotle/organon-owen-1…` but a clean transcription |
| `porphyry/sententiae-english-taylor.ccel.htm` | *Sententiae ad intelligibilia ducentes*, Thomas Taylor's translation (1823) |

Bekker's Berlin Academy edition (1831-1870) from Source Library
(https://sourcelibrary.org/book/<id>), licence CC BY-NC-SA 4.0:

| File | Source Library id | Contents |
|---|---|---|
| `aristotle/bekker-vol1.sourcelibrary-69afe65f.txt` | 69afe65fda5fa12b664a75a2 | Vol. I (Greek): Organon, Physics, De Caelo, De Gen. et Corr., Meteorologica, De Anima, Parva Naturalia, zoology |
| `aristotle/bekker-vol1.sourcelibrary-699376e7.txt` | 699376e7b0a84a5763961e8f | Vol. I again, from a second scan ("Complete Works") |
| `aristotle/bekker-vol2.sourcelibrary-69937973.txt` | 69937973b0a84a5763964d43 | Vol. II (Greek): minor works, Metaphysics, Ethics, Politics, Rhetoric, Poetics |
| `aristotle/bekker-vol3-latin.sourcelibrary-6a761f56.txt` | 6a761f56af6d06b393a52a44 | Vol. III: the Latin translations (a better text than the archive.org scan above) |
| `aristotle/bekker-vol4-scholia.sourcelibrary-69ae633c.txt` | 69ae633c5d11d232640c382c | Vol. IV: Scholia in Aristotelem (Brandis) |
| `aristotle/bekker-vol5-index-bonitz.sourcelibrary-69afed9f.txt` | 69afed9fa698aa1b74191c5d | Vol. V: Bonitz, Index Aristotelicus |

Each scan page (`[Page N]`) has Source Library's English translation, then the
transcription of the original (Greek or Latin) with Bekker's apparatus;
Bekker's line numbers appear as "In the margin" notes. The files are kept
byte-for-byte as downloaded, including Source Library's invisible provenance
mark (zero-width characters), so strip U+200B/U+200C/U+200D/U+FEFF before
searching. Source Library's page-image PDFs are in the project's shared files,
and the Munich Digital Library (BSB) has the volumes as bsb11726158 to
bsb11726162. Bekker numbers are not printed in these texts, so
`../logic-map.md` gives a line locator for each work.

Every Hugon volume now has three independent scans, for the copy comparison in step 2
of the pipeline.

`../aquinas/` holds the bilingual Latin/English HTML pages from
https://isidore.co/aquinas/: the Summa and every work the logic map cites (see its README).

Not committed here (kept in the project's shared files): Hugon's *24 Tesis
Tomistas* (Spanish), and the archive.org scans of Glenn's *Cosmology* and
Grenier's *Thomistic Philosophy*.
