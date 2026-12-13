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
                                     published(Edition) or claude.
      about(PassageId, Id)         a passage (text/3 Id) bears on concept Id.
      cites(Id, Ref)               a passage this doctrine rests on (the
                                   logic map's "cited" and "parallel"
                                   columns), with no quoted text.
      singular_name(Id)            Id names one thing that is not an
                                   individual of the Porphyrian tree
                                   (God, an angel), so propositions with
                                   it as subject are singular.

    Every text has a source.  A text that is not the original wording has
    a translator; translator(Id, en, claude) marks a translation made for
    this project, so it is never mistaken for a published one.
*/

:- encoding(utf8).

:- multifile
    singular_name/1,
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
