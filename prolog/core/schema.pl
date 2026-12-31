/*  core/schema.pl -- the shared data predicates of the knowledge base.

    The reasoning is written once over language-neutral IDs.  Everything
    that depends on a language lives in the facts declared here, which
    every content file adds to (they are multifile, in module user).

      concept(Id, Kind)            Id is a concept of this Kind
                                   (term, category, figure, mood, rule, ...).
      label(Id, Lang, Label)       short name of Id in Lang (la or en).
      lex(Id, Lang, Lexeme)        grammar for rendering sentences:
                                     noun(Form, Gender)   la, Gender m/f/n
                                     noun(Form, Article)  en, Article a/an/none
                                     adj(M, F, N)         la adjective
                                     adj(Form)            en adjective
                                     proper(Form)         proper name
      text(Id, Lang, Text)         a passage (string) attached to Id.
      source(Id, Lang, Ref)        where text(Id, Lang, _) comes from.
      translator(Id, Lang, Who)    who made a translated text:
                                     published(Edition), supplied(Site)
                                     (a website's own supplement to an
                                     edition), or claude.
      about(PassageId, Id)         a passage (text/3 Id) bears on concept Id.
      cites(Id, Ref)               a passage this doctrine rests on (the
                                   logic map's "cited" and "parallel"
                                   columns), with no quoted text.
      singular_name(Id)            Id names one thing that is not an
                                   individual of the Porphyrian tree
                                   (God, an angel), so propositions with
                                   it as subject are singular.
      plural_name(Id)              a singular name that names several
                                   together ("pater et filius"), so its
                                   copula is plural: sunt / are.
      name_gender(Id, G)           the Latin gender (m, f, n) of a name
                                   (lex proper/1), for the agreement of
                                   its predicates; neuter if absent
                                   ("terra est una", not "unum").

    The Summa (summa/) adds:

      question(Id, Part, N)        Id = st(Part, N), e.g. st(i, 2).
      article(Id, Q, N, NObj)      Id = st(Part, Q, N); NObj objections.
      conclusio(Article, Prop)     what St Thomas determines in the
                                   respondeo (one fact per proposition).
      ratio(Article, Piece, Premisses, Conclusion)
                                   an argument of the article: Piece is
                                   obj(N), sed_contra, respondeo,
                                   respondeo(K) when he gives several
                                   proofs, or ad(N).  Premisses are
                                   Id-Form, Form a prop/3 or a
                                   hypothetical if(P, Q); Id supra(Art)
                                   marks a conclusio of an earlier
                                   article, infra(Art) one shown later.
      solutio(Article, N, How)     how the reply meets objection N:
                                   nego(PremId) or
                                   distinguo(PremId, Concedo, Nego).
      sed_contra_correcta(Article, N)
                                   objection N is a Leonine "sed contra"
                                   that St Thomas answers in reply N: its
                                   conclusion is true, a premiss is not.
      conclusio_dicta(Article, Piece, Stated, ad(N))
                                   the conclusion an argument states
                                   when its premisses prove less, as
                                   reply N says; the ratio's own
                                   conclusion is what they prove.
      citation(Id, Lang, Text)     how a premiss Id is cited in a
                                   rendered proof.

    Every text has a source.  A text that is not the original wording has
    a translator; translator(Id, en, claude) marks a translation made for
    this project, so it is never mistaken for a published one.
*/

:- encoding(utf8).

:- multifile
    singular_name/1,
    plural_name/1,
    name_gender/2,
    question/3,
    article/4,
    conclusio/2,
    ratio/4,
    solutio/3,
    conclusio_dicta/4,
    sed_contra_correcta/2,
    citation/3,
    concept/2,
    about/2,
    label/3,
    lex/3,
    text/3,
    source/3,
    translator/3,
    cites/2.

:- dynamic
    singular_name/1,
    plural_name/1,
    name_gender/2,
    question/3,
    article/4,
    conclusio/2,
    ratio/4,
    solutio/3,
    conclusio_dicta/4,
    sed_contra_correcta/2,
    citation/3,
    concept/2,
    about/2,
    label/3,
    lex/3,
    text/3,
    source/3,
    translator/3,
    cites/2.

:- discontiguous
    singular_name/1,
    plural_name/1,
    question/3,
    article/4,
    conclusio/2,
    ratio/4,
    solutio/3,
    conclusio_dicta/4,
    sed_contra_correcta/2,
    citation/3,
    concept/2,
    about/2,
    label/3,
    lex/3,
    text/3,
    source/3,
    translator/3,
    cites/2.

language(la).
language(en).
