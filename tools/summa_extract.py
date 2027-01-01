#!/usr/bin/env python3
"""Extract questions of the Summa Theologiae into Prolog facts.

Latin: the Leonine text (Rome 1888) as transcribed by Corpus Thomisticum
(sources/aquinas/corpusthomisticum/sth1NNN.html), which labels every
piece: pr., arg. N, s. c., co., ad N.
English: the Fathers of the English Dominican Province, as printed on
isidore.co (sources/aquinas/summa/FP/FPNNN.html), whose rows carry the
labels "Objection N:", "On the contrary,", "I answer that,", "Reply to
Objection N:".

Usage:  python3 -I tools/summa_extract.py [--part FS] FIRST LAST OUTDIR
writes OUTDIR/qNNN.pl for the questions FIRST..LAST of the Prima Pars
(FP, the default) or of the Prima Secundae (FS: Corpus Thomisticum
sth2NNN.html, isidore.co FS/FSNNN.html, ids st(i_ii, Q, A)).
The pieces are matched by label, not by position, and the script stops
if a piece is missing in either language.
"""

import html
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CT = ROOT / "sources/aquinas/corpusthomisticum"
ISI = ROOT / "sources/aquinas/summa/FP"
# The part being extracted; main() switches it, and the tables keyed by
# question below, to the Prima Secundae with --part FS.
PART = {"ct": "I", "isi": "FP", "id": "i", "ref": "part(1)", "dir": "prima_pars",
        "name": "I"}
FS_PART = {"ct": "I-II", "isi": "FS", "id": "i_ii", "ref": "part(i_ii)",
           "dir": "prima_secundae", "name": "I-II"}
FS_CT_FILES = ["sth2001.html", "sth2006.html"]
CT_FILES = ["sth1002.html", "sth1003.html", "sth1015.html", "sth1028.html",
            "sth1044.html", "sth1050.html", "sth1065.html",
            "sth1075.html", "sth1077.html", "sth1084.html", "sth1090.html",
            "sth1103.html"]

# Questions of one article (I qq.71-72): no prologue and no article
# title of their own.  The Leonine prints the prologue's sentence at the
# head of arg. 1, and isidore.co puts it in the first row of the table.
SINGLE = {71, 72}
AD_ALL = [(39, 8), (52, 2), (54, 5), (58, 5), (90, 3), (97, 4)]
# Misprints on isidore.co: (wrong, right).  q.70 a.2: "illuminent
# terram" is printed "give life to the earth".
EN_FIXES = {46: [("Objection 1:</i></b>: Further, eternal action", "Objection 10:</i></b> Further, eternal action"),
           ("Reply to Objection 1:</i></b>: Given the action", "Reply to Objection 10:</i></b> Given the action")],
            70: [("firmament and give life to the earth", "firmament and give light to the earth")],
            82: [("the will desires nothing.", "the will desires nothing of necessity."),
                 ("that it anything is necessary", "that if anything is necessary"),
                 ("holds the intellect to be the higher power than the intellect.",
                  "holds the intellect to be the highest power of the soul.")],
            # q.90 a.1 arg. 3: "quaecumque sunt, et nullo modo differunt".
            90: [("things that exist and do differ are the same", "things that exist and do not differ are the same")],
            # q.114: the anchor of a.5 is printed as a.4's again.
            114: [('every creature is subject."<br>\n  </table>\n  <hr>\n  <a name="FPQ114A4THEP1"',
                   'every creature is subject."<br>\n  </table>\n  <hr>\n  <a name="FPQ114A5THEP1"')]}
SC_AS_OBJ = {(28, 4): 1, (29, 2): 2, (32, 3): 2, (48, 5): 1, (74, 1): 2}
# Pieces the Dominican translation leaves out.  isidore.co supplies its
# own English for them, marked "[missing in Benziger]"; those are kept
# with translator supplied(isidore_co).  At I q.76 a.3 the Dominican
# "Objection 3" translates the Leonine arg. 4 and leaves out arg. 3 (the
# embryo), and isidore.co's supplement translates arg. 4 again: so the
# Dominican text goes to arg. 4, and arg. 3 is translated here.
MISSING = "[missing in Benziger]"
OWN_EN = {(76, 3, "obj(3)"): "Further, the Philosopher says (De Gener. Animal. ii, 3) "
          "that the embryo is an animal before it is a man. But this could not be, if "
          "the essence of the sensitive and of the intellectual soul were the same; for "
          "it is an animal by its sensitive soul, and a man by its intellectual soul. "
          "Therefore in man there is not one essence of the sensitive and the "
          "intellectual soul.",
          # I q.117 a.2 s.c.: the Benziger text (isidore.co, CCEL) prints the
          # first lines of the respondeo here in place of the sed contra.
          (117, 2, "sed_contra"): "Dionysius says (Div. Nom. iv) "
          "that all the Divine enlightenments are borne to men through the angels. "
          "Therefore the angels are not instructed by men concerning Divine things."}
MOVE_EN = {(76, 3, "obj(3)"): "obj(4)"}

ORDINALS = ["primo", "secundo", "tertio", "quarto", "quinto", "sexto",
            "septimo", "octavo", "nono", "decimo", "undecimo",
            "duodecimo", "decimotertio", "decimoquarto", "decimoquinto",
            "decimosexto", "tertiodecimo", "quartodecimo", "quintodecimo",
            "sextodecimo"]


def clean(s):
    s = re.sub(r"<br\s*/?>", " ", s, flags=re.I)
    s = re.sub(r"<[^>]+>", "", s)
    s = html.unescape(s).replace("\xa0", " ")
    s = re.sub(r"\s+", " ", s).strip()
    # The isidore.co pages end with a converter's footer, which would
    # otherwise stick to the last English reply of each question.
    return re.sub(r"\s*This document converted to HTML on [^.]*\.$", "", s)


# ---------------------------------------------------------------- Latin

def latin_pieces():
    """{(q, a, piece): text}; a = 0 for the prologue."""
    out = {}
    sc_seen = {}
    for f in CT_FILES:
        s = (CT / f).read_text(encoding="utf-8", errors="replace")
        for title, body in re.findall(
                r'<P TITLE="%s q\. ([^"]+)">(.*?)</P>' % re.escape(PART["ct"]), s, flags=re.S):
            body = re.sub(r'<SPAN CLASS="ref">.*?</SPAN>', "", body, flags=re.S)
            m = re.fullmatch(r"(\d+) (?:pr\.|a\. (\d+) (arg\. \d+|s\. c\.|co\.|ad \d+|ad arg\.)(?: (\d+))?)",
                             title.strip())
            m1 = re.fullmatch(r"(\d+) (arg\. \d+|s\. c\.|co\.|ad \d+)", title.strip())
            if m1 and int(m1.group(1)) in SINGLE:
                q, a, p = int(m1.group(1)), 1, m1.group(2)
                m = None
            elif not m:
                raise SystemExit("unknown Latin piece: " + title)
            else:
                q = int(m.group(1))
                a = int(m.group(2) or 0)
                p = m.group(3)
            if p is None:
                piece = "prologue"
            elif p.startswith("arg."):
                piece = "obj(%s)" % p.split()[1]
            elif p == "s. c.":
                piece = "sed_contra"
            elif p == "co.":
                piece = "respondeo"
            elif p == "ad arg.":
                piece = "ad(all)"
            else:
                piece = "ad(%s)" % p.split()[1]
            if piece == "obj(1)" and q in SINGLE:
                pro, rest = re.split(r"(?=Et videtur quod)", clean(body), maxsplit=1)
                out[(q, 0, "prologue")] = pro.strip()
                out[(q, a, piece)] = rest
                continue
            if piece == "sed_contra":
                sc_seen.setdefault((q, a), []).append(m.group(4) if m else None)
                piece = "sed_contra#%d" % len(sc_seen[(q, a)])
            key = (q, a, piece)
            out[key] = (out[key] + " " if key in out else "") + clean(body)
    # A sed contra that argues against the respondeo and is answered by
    # an "ad N" after the objections; the English numbers it as an
    # objection (I q.28 a.4 "Sed contra, videtur quod sint pauciores",
    # answered "ad quintum"; I q.29 a.2 and q.32 a.3, s. c. 1-2,
    # answered "ad 4-5").
    # Not so I q.13 a.5, whose ad 4 answers a true sed contra.
    for (q, a), n in SC_AS_OBJ.items():
        n_obj = max(int(p[4:-1]) for (qq, aa, p) in out
                    if (qq, aa) == (q, a) and p.startswith("obj("))
        for i in range(n):
            out[(q, a, "obj(%d)" % (n_obj + 1 + i))] = out.pop((q, a, "sed_contra#%d" % (i + 1)))
    # I q.39 a.8 has one closing reply, "Ad illud vero quod de aliis
    # quaeritur", which the Leonine numbers "ad 1" but which answers the
    # remaining points of all five objections.
    for (q, a) in AD_ALL:
        out[(q, a, "ad(all)")] = out.pop((q, a, "ad(1)"))
    for (q, a, p) in sorted(k for k in out if k[2].startswith("sed_contra#")):
        text = out.pop((q, a, p))
        key = (q, a, "sed_contra")
        out[key] = (out[key] + " " if key in out else "") + text
    return out


# ---------------------------------------------------------------- English

LABELS = [
    (r"Objection (\d+):", lambda m: "obj(%s)" % m.group(1)),
    (r"On the contrary,", lambda m: "sed_contra"),
    (r"I answer that,", lambda m: "respondeo"),
    (r"Reply to Objection (\d+):", lambda m: "ad(%s)" % m.group(1)),
    (r"(?=This is a sufficient Reply to the Objections\.)", lambda m: "ad(all)"),
]


def norm(s):
    return re.sub(r"[^a-z]", "", s.lower())[:30]


def english_question(q, la):
    """English pieces of question q, keyed (article, piece).

    A row of the isidore.co table has the Latin in its first cell and the
    English in its last.  A row starts a new piece when its Latin cell is
    the beginning of a Corpus Thomisticum piece of the same article (the
    English labels are not always there: "This suffices for the Reply to
    the Second Objection"); otherwise it continues the piece before.
    """
    s = (ROOT / "sources/aquinas/summa" / PART["isi"] / ("%s%03d.html" % (PART["isi"], q))).read_text(encoding="utf-8")
    for bad, good in EN_FIXES.get(q, []):
        if bad not in s:
            raise SystemExit("q%d: English fix no longer applies: %s" % (q, bad))
        s = s.replace(bad, good)
    parts = re.split(r'<a name="%sQ%dA(\d+)THEP1"' % (PART["isi"], q), s)
    head, arts = parts[0], parts[1:]
    if q in SINGLE:
        # One table: its first row is the prologue, the rest the article,
        # whose title is the question's.
        h3 = re.search(r"<h3[^>]*>.*?</h3>", s, flags=re.S).group(0)
        table = re.search(r"<table.*?</table>", s, flags=re.S).group(0)
        rows = re.split(r"(?=<tr[^>]*>)", table)
        head = h3 + rows[0] + rows[1] + "</table>"
        arts = ["1", h3 + "".join(rows[2:])]
    out = {}
    # Question title: last line of the h3 ("THE EXISTENCE OF GOD (THREE ARTICLES)").
    h3 = re.search(r"<h3[^>]*>(.*?)</h3>", head, flags=re.S).group(1)
    lines = [clean(x) for x in re.split(r"<br\s*/?>", h3) if clean(x)]
    out["qtitle"] = re.sub(r"\s*\([A-Z ]+ARTICLES?\)$", "", lines[-1])
    # Prologue: the English cells of the head table, before the list of articles.
    out[(0, "prologue")] = english_prologue(head)
    for i in range(0, len(arts), 2):
        a = int(arts[i])
        body = arts[i + 1]
        starts = {norm(t): p for (qq, aa, p), t in la.items() if qq == q and aa == a}
        title = clean(re.search(r"<h3[^>]*>(.*?)</h3>", body, flags=re.S).group(1))
        # A translator's note in a title ("the virtuous*, ... [*"Bonum
        # honestum" is ...]") belongs to the page, not to the title.
        out[(a, "title")] = re.sub(r"\*", "", re.sub(r"\s*\[\*.*\]", "", title))
        current = None
        if "<tr" in body:
            rows = [re.split(r"<td[^>]*>", row)[1:] for row in re.split(r"<tr[^>]*>", body)[1:]]
        else:
            # English only, in paragraphs (I-II q.5): every piece is
            # found by its label, and an unlabelled paragraph continues
            # the piece before it.
            after = re.split(r"</h3>", body, maxsplit=1)[1]
            rows = [[x] for x in re.split(r"<p[^>]*>", after)[1:] if clean(x)]
        for cells in rows:
            text = clean(cells[-1])
            piece = starts.get(norm(clean(cells[0]))) if len(cells) == 2 else None
            for pat, f in LABELS:
                m = re.match(pat, text)
                if m:
                    if piece is not None and piece != f(m):
                        # isidore.co repeats a Latin cell (I q.10 a.1 arg. 5):
                        # the English label is right.
                        print("note: q%d a%d: English %s beside Latin of %s"
                              % (q, a, f(m), piece), file=sys.stderr)
                    piece = f(m)
                    text = text[m.end():].strip()
                    break
            if piece is not None and piece == current:
                # The English label stood one row before its Latin
                # (I q.19 a.8: an empty Latin cell beside "I answer that").
                piece = None
            if piece is None and current is None and text.startswith("[*"):
                # A translator's note before the first objection (I q.48
                # a.5: "[*Pain here means penalty ...]") is not St Thomas's.
                continue
            if piece is None:
                if current is None:
                    raise SystemExit("unlabelled first row in q%d a%d" % (q, a))
                out[(a, current)] += " " + text      # continuation row
                continue
            if (a, piece) in out:
                raise SystemExit("duplicate %s in q%d a%d" % (piece, q, a))
            out[(a, piece)] = text
            current = piece
    return out


def fix_english(q, en):
    """Move and supply the pieces listed in MOVE_EN and OWN_EN; return
    the translator of each piece that is not the Dominican Fathers'."""
    who = {}
    for (qq, a, p), to in MOVE_EN.items():
        if qq == q:
            if en[(a, p)].startswith(MISSING) or not en[(a, to)].startswith(MISSING):
                raise SystemExit("q%d a%d: English move no longer applies" % (q, a))
            en[(a, to)] = en[(a, p)]
    for (qq, a, p), t in OWN_EN.items():
        if qq == q:
            en[(a, p)] = t
            who[(a, p)] = ["claude"]
    for k, t in en.items():
        if isinstance(k, tuple) and t.startswith(MISSING):
            # The supplement keeps its own label ("Reply to Objection 3:"),
            # which the Dominican pieces lose when the rows are split.
            en[k] = re.sub(r"^(?:Objection \d+:|Reply to Objection \d+:)\s*", "",
                           t[len(MISSING):].strip())
            who[k] = ["supplied(isidore_co)"]
        elif isinstance(k, tuple) and MISSING in t:
            # A supplement continuing a Dominican piece (I q.89 a.3: the
            # second argument of the sed contra).
            en[k] = re.sub(r"\s*" + re.escape(MISSING) + r"\s*", " ", t)
            who[k] = ["published(dominican_fathers_1920)", "supplied(isidore_co)"]
    return who


def english_prologue(head):
    table = re.search(r"<table.*?</table>", head, flags=re.S)
    if table is None:
        # English only, in paragraphs (I-II q.5): the sentence before the
        # numbered list of articles.
        after = re.split(r"</h3>", head, maxsplit=1)[1]
        paras = [clean(x) for x in re.split(r"<p[^>]*>", after)]
        return " ".join(t for t in paras if t and not re.match(r"\(\d+\)", t))
    table = table.group(0)
    texts = []
    for row in re.split(r"<tr[^>]*>", table)[1:]:
        cells = re.split(r"<td[^>]*>", row)[1:]
        t = clean(cells[-1])
        if re.match(r"\(\d+\)", t):
            continue
        texts.append(t)
    return " ".join(texts)


# ---------------------------------------------------------------- Latin titles

def split_fixed(q, prologue):
    for old, new in PROLOGUE_SPLIT_FIXES.get(q, []):
        if old not in prologue:
            raise SystemExit("q%d: prologue fix no longer applies" % q)
        prologue = prologue.replace(old, new)
    return prologue


def latin_titles(prologue, n):
    """The articles as the prologue lists them: 'Primo, utrum ...'."""
    pat = r"\b(" + "|".join(o.capitalize() for o in ORDINALS) + r")(?:,| )\s*(.*?)(?=(?:\b(?:" + \
        "|".join(o.capitalize() for o in ORDINALS) + r")(?:,| ))|$)"
    found = re.findall(pat, prologue)
    # keep the last run of n ordinals (earlier ones divide the treatise)
    titles = [t.strip().rstrip(".").strip() for _, t in found][-n:]
    titles = [t[0].upper() + t[1:] for t in titles]
    if len(titles) != n:
        raise SystemExit("prologue lists %d articles, expected %d" % (len(titles), n))
    return titles


# ---------------------------------------------------------------- Prolog

def pl_string(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def pl_atom(s):
    return "'" + s.replace("\\", "\\\\").replace("'", "\\'") + "'"


# The question titles of the Leonine edition; Corpus Thomisticum prints
# only "Quaestio N".
# Where the prologue lists two articles in another order than the
# Leonine text has them, the titles are swapped back: in I q.76 the
# prologue puts "mediante aliquo alio corpore" sixth and "mediante aliquo
# accidente" seventh, while a.6 is on the accidental dispositions and a.7
# on the body in between.
PROLOGUE_SWAPS = {76: [(6, 7)]}
# Misprints in a Corpus Thomisticum prologue that hide where an article's
# title begins (I-II q.8: "Secundum, utrum"; q.12: "vel voluntatis secundo, utrum"); used only to
# split the titles, the prologue text is kept as printed.
PROLOGUE_SPLIT_FIXES = {}

LATIN_QTITLES = {
    2: "De Deo, an Deus sit",
    3: "De Dei simplicitate",
    4: "De Dei perfectione",
    5: "De bono in communi",
    6: "De bonitate Dei",
    7: "De infinitate Dei",
    8: "De existentia Dei in rebus",
    9: "De Dei immutabilitate",
    10: "De Dei aeternitate",
    11: "De unitate Dei",
    12: "Quomodo Deus a nobis cognoscatur",
    13: "De nominibus Dei",
    14: "De scientia Dei",
    15: "De ideis",
    16: "De veritate",
    17: "De falsitate",
    18: "De vita Dei",
    19: "De voluntate Dei",
    20: "De amore Dei",
    21: "De iustitia et misericordia Dei",
    22: "De providentia Dei",
    23: "De praedestinatione",
    24: "De libro vitae",
    25: "De divina potentia",
    26: "De divina beatitudine",
    27: "De processione divinarum personarum",
    28: "De relationibus divinis",
    29: "De personis divinis",
    30: "De pluralitate personarum in divinis",
    31: "De his quae ad unitatem vel pluralitatem pertinent in divinis",
    32: "De divinarum personarum cognitione",
    33: "De persona Patris",
    34: "De persona Filii",
    35: "De imagine",
    36: "De persona Spiritus Sancti",
    37: "De nomine Spiritus Sancti quod est Amor",
    38: "De nomine Spiritus Sancti quod est Donum",
    39: "De personis ad essentiam relatis",
    40: "De personis in comparatione ad relationes sive proprietates",
    41: "De personis in comparatione ad actus notionales",
    42: "De aequalitate et similitudine divinarum personarum ad invicem",
    43: "De missione divinarum personarum",
    44: "De processione creaturarum a Deo, et de omnium entium prima causa",
    45: "De modo emanationis rerum a primo principio",
    46: "De principio durationis rerum creatarum",
    47: "De distinctione rerum in communi",
    48: "De distinctione rerum in speciali",
    49: "De causa mali",
    50: "De substantia angelorum absolute",
    51: "De comparatione angelorum ad corpora",
    52: "De comparatione angelorum ad loca",
    53: "De motu locali angelorum",
    54: "De cognitione angelorum",
    55: "De medio cognitionis angelicae",
    56: "De cognitione angelorum ex parte rerum immaterialium",
    57: "De cognitione angelorum ex parte rerum materialium",
    58: "De modo cognitionis angelicae",
    59: "De voluntate angelorum",
    60: "De amore seu dilectione angelorum",
    61: "De productione angelorum in esse naturae",
    62: "De perfectione angelorum in esse gratiae et gloriae",
    63: "De malitia angelorum quantum ad culpam",
    64: "De poena daemonum",
    65: "De opere creationis creaturae corporalis",
    66: "De ordine creationis ad distinctionem",
    67: "De opere distinctionis secundum se",
    68: "De opere secundae diei",
    69: "De opere tertiae diei",
    70: "De opere ornatus, quantum ad quartam diem",
    71: "De opere quintae diei",
    72: "De opere sextae diei",
    73: "De his quae pertinent ad septimum diem",
    74: "De omnibus septem diebus in communi",
    75: "De homine, qui ex spirituali et corporali substantia componitur, et primo, quantum ad essentiam animae",
    76: "De unione animae ad corpus",
    77: "De his quae pertinent ad potentias animae in generali",
    78: "De potentiis animae in speciali",
    79: "De potentiis intellectivis",
    80: "De potentiis appetitivis in communi",
    81: "De sensualitate",
    82: "De voluntate",
    83: "De libero arbitrio",
    84: "Quomodo anima coniuncta intelligat corporalia, quae sunt infra ipsam",
    85: "De modo et ordine intelligendi",
    86: "Quid intellectus noster in rebus materialibus cognoscat",
    87: "Quomodo anima intellectiva cognoscat seipsam, et ea quae in se sunt",
    88: "Quomodo anima humana cognoscat ea quae supra se sunt",
    89: "De cognitione animae separatae",
    90: "De prima hominis productione quantum ad animam",
    91: "De productione corporis primi hominis",
    92: "De productione mulieris",
    93: "De fine sive termino productionis hominis",
    94: "De statu et conditione primi hominis quantum ad intellectum",
    95: "De his quae pertinent ad voluntatem primi hominis, scilicet de gratia et iustitia",
    96: "De dominio quod competebat homini in statu innocentiae",
    97: "De conservatione individui secundum primum statum",
    98: "De conservatione speciei",
    99: "De conditione prolis generandae quantum ad corpus",
    100: "De conditione prolis generandae quantum ad iustitiam",
    101: "De conditione prolis generandae quantum ad scientiam",
    102: "De loco hominis, qui est Paradisus",
    103: "De gubernatione rerum in communi",
    104: "De effectibus divinae gubernationis in speciali",
    105: "De mutatione creaturarum a Deo",
    106: "Quomodo una creatura moveat aliam",
    107: "De locutionibus Angelorum",
    108: "De ordinatione Angelorum secundum hierarchias et ordines",
    109: "De ordinatione malorum Angelorum",
    110: "De praesidentia Angelorum super creaturam corporalem",
    111: "De actione Angelorum in homines",
    112: "De missione Angelorum",
    113: "De custodia bonorum Angelorum",
    114: "De impugnatione Daemonum",
    115: "De actione corporalis creaturae",
    116: "De fato",
    117: "De his quae pertinent ad actionem hominis",
    118: "De traductione hominis ex homine quantum ad animam",
    119: "De propagatione hominis quantum ad corpus",
}


# The Prima Secundae: its own tables, keyed by question as above.
FS_SINGLE = set()
# I-II q.6 a.8: "Et per hoc patet responsio ad obiecta", one reply to all.
FS_AD_ALL = [(6, 8)]
FS_SC_AS_OBJ = {}
# I-II q.5 a.8: the reply to the first objection ("Et per hoc patet
# responsio ad primum") closes the English respondeo without a label.
FS_EN_FIXES = {1: [("I answer that Each thing", "I answer that, Each thing")],
               5: [(" Wherefore the reply to the first Objection is clear.<br>",
                    "<br>\n  <p><b><i>Reply to Objection 1:</i></b> Wherefore the reply to the first Objection is clear.<br>")],
               # I-II q.10 a.3 s.c. drops the "not" of "Non ergo ... movetur".
               10: [("Therefore man's will is moved of necessity by the lower appetite",
                     "Therefore man's will is not moved of necessity by the lower appetite")],
               # I-II q.11 a.2 ad 1: the Latin of ad 2 is pasted after the English.
               11: [("speaking there of perfect enjoyment. Ad secundum dicendum quod non oportet quod fruitio sit ultimi finis simpliciter, sed eius quod habetur ab unoquoque pro ultimo fine.",
                     "speaking there of perfect enjoyment.")],
               # I-II q.17 a.6 ad 3 stands without its label.
               17: [("The reply to the third object is evident from what has been said.",
                     "Reply to Objection 3: The reply to the third object is evident from what has been said.")]}
# I-II q.3 a.2 ad 5, "Et per hoc patet solutio ad quintum, et ad sextum":
# the Benziger English leaves the line out.
FS_OWN_EN = {(3, 2, "ad(5)"): "And by this the reply to the fifth and the sixth "
             "objections is clear."}
FS_MOVE_EN = {}
FS_PROLOGUE_SWAPS = {}
FS_PROLOGUE_SPLIT_FIXES = {8: [("Secundum, utrum", "Secundo, utrum")],
                           12: [("vel voluntatis secundo, utrum", "vel voluntatis. Secundo, utrum")],
                           20: [("vel in actu exteriori secundo, utrum", "vel in actu exteriori. Secundo, utrum")]}

FS_LATIN_QTITLES = {
    1: "De ultimo fine hominis",
    2: "De his in quibus hominis beatitudo consistit",
    3: "Quid sit beatitudo",
    4: "De his quae ad beatitudinem exiguntur",
    5: "De adeptione beatitudinis",
    6: "De voluntario et involuntario",
    7: "De circumstantiis humanorum actuum",
    8: "De voluntate, quorum sit ut volitorum",
    9: "De motivo voluntatis",
    10: "De modo quo voluntas movetur",
    11: "De fruitione, quae est actus voluntatis",
    12: "De intentione",
    13: "De electione, quae est actus voluntatis respectu eorum quae sunt ad finem",
    14: "De consilio, quod electionem praecedit",
    15: "De consensu, qui est actus voluntatis in comparatione ad ea quae sunt ad finem",
    16: "De usu, qui est actus voluntatis in comparatione ad ea quae sunt ad finem",
    17: "De actibus imperatis a voluntate",
    18: "De bonitate et malitia humanorum actuum in generali",
    19: "De bonitate et malitia actus interioris voluntatis",
    20: "De bonitate et malitia exteriorum actuum humanorum",
    21: "De his quae consequuntur actus humanos ratione bonitatis et malitiae",
}


def en_qtitle(t):
    t = t.capitalize().replace("\u2014", ", as ")
    for name in ("God", "Father", "Son", "Holy Ghost"):
        t = re.sub(r"\b%s\b" % name.lower(), name, t)
    return t


def ref(q, a, piece):
    base = "aquinas(summa_theologiae, %s, q(%d)" % (PART["ref"], q)
    if a == 0:
        return base + ", prologue)"
    return base + ", a(%d), %s)" % (a, piece)


def write_question(q, la, en, outdir):
    arts = sorted({a for (qq, a, _) in la if qq == q and a > 0})
    en_arts = sorted({k[0] for k in en if isinstance(k, tuple) and k[0] > 0})
    if arts != en_arts:
        raise SystemExit("q%d: articles differ: %s vs %s" % (q, arts, en_arts))
    titles = ([LATIN_QTITLES[q]] if q in SINGLE
              else latin_titles(split_fixed(q, la[(q, 0, "prologue")]), len(arts)))
    for a, b in PROLOGUE_SWAPS.get(q, []):
        titles[a - 1], titles[b - 1] = titles[b - 1], titles[a - 1]
    L = []
    w = L.append
    P = PART["id"]
    w("/*  summa/data/%s/q%03d.pl -- Summa Theologiae %s q.%d, %s." % (PART["dir"], q, PART["name"], q, en_qtitle(en["qtitle"])))
    w("")
    w("    Generated by tools/summa_extract.py; do not edit by hand.")
    w("    Latin: Leonine text (1888) as transcribed by Corpus Thomisticum")
    w("    (sources/aquinas/corpusthomisticum/).  English: Fathers of the")
    w("    English Dominican Province (sources/aquinas/summa/%s/%s%03d.html)." % (PART["isi"], PART["isi"], q))
    w("    The arguments built on these texts are in summa/%s/." % PART["dir"])
    w("*/")
    w("")
    w(":- encoding(utf8).")
    w("")
    w(":- discontiguous text/3, source/3, translator/3, about/2, label/3.")
    w("")
    w("question(st(%s, %d), part(%s), %d)." % (P, q, P, q))
    for n, a in enumerate(arts):
        npieces = sorted(k[2] for k in la if k[0] == q and k[1] == a)
        nobj = sum(1 for p in npieces if p.startswith("obj("))
        w("article(st(%s, %d, %d), st(%s, %d), %d, %d)." % (P, q, a, P, q, a, nobj))
    w("")
    w("label(st(%s, %d), la, %s)." % (P, q, pl_atom(LATIN_QTITLES[q])))
    w("label(st(%s, %d), en, %s)." % (P, q, pl_atom(en_qtitle(en["qtitle"]))))
    for n, a in enumerate(arts):
        w("label(st(%s, %d, %d), la, %s)." % (P, q, a, pl_atom(titles[n])))
        w("label(st(%s, %d, %d), en, %s)." % (P, q, a, pl_atom(en_qtitle(en["qtitle"]) if q in SINGLE
                                                         else en[(a, "title")])))
    w("")
    who = fix_english(q, en)
    pieces = [(0, "prologue")]
    for a in arts:
        ps = [k[2] for k in la if k[0] == q and k[1] == a]
        order = sorted(ps, key=lambda p: (["obj", "sed_contra", "respondeo", "ad"].index(p.split("(")[0]),
                                          int(re.sub(r"\D", "", p) or 0)))
        pieces += [(a, p) for p in order]
    for a, p in pieces:
        if (q, a, p) not in la:
            raise SystemExit("q%d a%d %s: no Latin" % (q, a, p))
        if (a, p) not in en:
            raise SystemExit("q%d a%d %s: no English" % (q, a, p))
        pid = "st(%s, %d, %s)" % (P, q, "prologue" if a == 0 else "%d, %s" % (a, p))
        w("text(%s, la," % pid)
        w("     %s)." % pl_string(la[(q, a, p)]))
        w("source(%s, la, %s)." % (pid, ref(q, a, p)))
        w("text(%s, en," % pid)
        w("     %s)." % pl_string(en[(a, p)]))
        w("source(%s, en, %s)." % (pid, ref(q, a, p)))
        for t in who.get((a, p), ["published(dominican_fathers_1920)"]):
            w("translator(%s, en, %s)." % (pid, t))
        w("about(%s, %s)." % (pid, "st(%s, %d)" % (P, q) if a == 0 else "st(%s, %d, %d)" % (P, q, a)))
        w("")
    extra = set(k for k in en if isinstance(k, tuple)) - set(pieces) - {(a, "title") for a in arts}
    if extra:
        raise SystemExit("q%d: English pieces with no Latin: %s" % (q, sorted(extra)))
    Path(outdir, "q%03d.pl" % q).write_text("\n".join(L), encoding="utf-8")
    return len(arts), len(pieces)


def main():
    global PART, CT_FILES, SINGLE, AD_ALL, SC_AS_OBJ, EN_FIXES, OWN_EN, MOVE_EN, \
        PROLOGUE_SWAPS, PROLOGUE_SPLIT_FIXES, LATIN_QTITLES
    args = sys.argv[1:]
    if args[:2] == ["--part", "FS"]:
        args = args[2:]
        PART, CT_FILES = FS_PART, FS_CT_FILES
        SINGLE, AD_ALL, SC_AS_OBJ, EN_FIXES, OWN_EN, MOVE_EN, PROLOGUE_SWAPS = \
            FS_SINGLE, FS_AD_ALL, FS_SC_AS_OBJ, FS_EN_FIXES, FS_OWN_EN, FS_MOVE_EN, FS_PROLOGUE_SWAPS
        LATIN_QTITLES = FS_LATIN_QTITLES
        PROLOGUE_SPLIT_FIXES = FS_PROLOGUE_SPLIT_FIXES
    first, last, outdir = int(args[0]), int(args[1]), args[2]
    la = latin_pieces()
    Path(outdir).mkdir(parents=True, exist_ok=True)
    for q in range(first, last + 1):
        n, p = write_question(q, la, english_question(q, la), outdir)
        print("q%d: %d articles, %d pieces" % (q, n, p))


if __name__ == "__main__":
    main()
