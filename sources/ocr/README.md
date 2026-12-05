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

Every Hugon volume now has three independent scans, for the copy comparison in step 2
of the pipeline.

`../aquinas/` holds the bilingual Latin/English HTML pages from
https://isidore.co/aquinas/ for the Logic works.

Not committed here (kept in the project's shared files): Hugon's *24 Tesis
Tomistas* (Spanish), and the archive.org scans of Glenn's *Cosmology* and
Grenier's *Thomistic Philosophy*.
