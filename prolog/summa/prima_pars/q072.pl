/*  summa/prima_pars/q072.pl -- I q.72, De opere sextae diei: the
    arguments of its one article.

    As on the fifth day the middle body is adorned, answering to the
    second day, so on the sixth the lowest body, the earth, is adorned
    by the production of the land animals, answering to the third day;
    and so the earth is named in both.  For Augustine the land animals
    are produced here in potency, for the other holy writers in act.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum convenienter describatur opus sextae diei.

conclusio(st(i, 72, 1), prop(a, productio_animalium_terrestrium, fittingly_placed_on_the_sixth_day)).
conclusio(st(i, 72, 1), prop(a, productio_animalium_terrestrium, fittingly_described)).

ratio(st(i, 72, 1), obj(1),
      [ recte_dicitur_anima_vivens_de_eo_quod_est_ipsa_anima - prop(a, fittingly_described_by_the_words_let_the_earth_bring_forth_the_living_creature, a_production_of_things_that_are_themselves_living_souls),
        terrestria_animalia_non_sunt_ipsa_anima_vivens - prop(e, productio_animalium_terrestrium, a_production_of_things_that_are_themselves_living_souls) ],
      prop(e, productio_animalium_terrestrium, fittingly_described_by_the_words_let_the_earth_bring_forth_the_living_creature)).
ratio(st(i, 72, 1), obj(2),
      [ iumenta_et_bestiae_sub_quadrupedibus_computantur - prop(a, enumeratio_quadrupedum, a_division_of_a_genus_against_its_species),
        genus_non_debet_dividi_contra_speciem - prop(e, a_division_of_a_genus_against_its_species, fittingly_made) ],
      prop(e, enumeratio_quadrupedum, fittingly_made)).
ratio(st(i, 72, 1), obj(3),
      [ in_factione_hominis_non_fit_mentio_de_genere - prop(e, factio_hominis, described_with_mention_of_genus_and_species),
        sicut_alia_animalia_ita_et_homo - if(prop(e, factio_hominis, described_with_mention_of_genus_and_species), prop(e, productio_animalium_terrestrium, fittingly_described_with_mention_of_genus_and_species)) ],
      prop(e, productio_animalium_terrestrium, fittingly_described_with_mention_of_genus_and_species)).
ratio(st(i, 72, 1), obj(4),
      [ animalia_terrestria_magis_similia_homini - prop(a, productio_animalium_terrestrium, a_production_of_animals_more_like_man_than_birds_and_fishes),
        multo_fortius_benedici_debuit - prop(a, a_production_of_animals_more_like_man_than_birds_and_fishes, needing_to_be_expressly_said_to_be_blessed) ],
      prop(a, productio_animalium_terrestrium, needing_to_be_expressly_said_to_be_blessed)).
ratio(st(i, 72, 1), obj(5),
      [ quaedam_animalia_generantur_ex_putrefactione - prop(a, a_generation_of_animals_from_putrefaction, a_generation_from_corruption),
        corruptio_non_convenit_primae_institutioni - prop(e, a_generation_from_corruption, fitting_to_the_first_institution_of_things) ],
      prop(e, a_generation_of_animals_from_putrefaction, fitting_to_the_first_institution_of_things)).
ratio(st(i, 72, 1), obj(6),
      [ quaedam_animalia_sunt_venenosa_et_homini_noxia - prop(a, productio_animalium_venenosorum, a_production_of_things_harmful_to_man),
        nihil_debuit_esse_homini_nocivum_ante_peccatum - prop(e, a_production_of_things_harmful_to_man, fittingly_made_before_sin) ],
      prop(e, productio_animalium_venenosorum, fittingly_made_before_sin)).
ratio(st(i, 72, 1), sed_contra,
      [ in_contrarium_sufficit_auctoritas_scripturae_de_animalibus - prop(a, productio_animalium_terrestrium, fittingly_described) ],
      prop(a, productio_animalium_terrestrium, fittingly_described)).
%   As on the fifth day the middle body is adorned, so on the sixth the
%   lowest body, the earth, by the production of the land animals.
ratio(st(i, 72, 1), respondeo(1),
      [ in_sexto_die_ornatur_ultimum_corpus - prop(a, productio_animalium_terrestrium, the_adornment_of_the_lowest_body),
        sicut_in_die_quinto_ornatur_medium_corpus - prop(a, the_adornment_of_the_lowest_body, fittingly_placed_on_the_sixth_day) ],
      prop(a, productio_animalium_terrestrium, fittingly_placed_on_the_sixth_day)).
%   The sixth day answers to the third, and so the earth is named in
%   both.
ratio(st(i, 72, 1), respondeo(2),
      [ utrobique_fit_mentio_de_terra - prop(a, productio_animalium_terrestrium, described_with_mention_of_the_earth),
        respondet_tertiae_diei - prop(a, described_with_mention_of_the_earth, fittingly_described) ],
      prop(a, productio_animalium_terrestrium, fittingly_described)).
%   Ad 1: Scripture's ways of speaking mark the grades of life (Basil):
%   of the plants only generation is said; the fishes are "creeping
%   creatures having life", bodies having something of a soul; the land
%   animals, more perfect in life, "living souls", as it were souls
%   ruling their bodies; and man's life, most perfect, is said to be
%   produced not by earth or water but by God.
ratio(st(i, 72, 1), ad(1),
      [ perfectiora_sunt_terrestria_avibus_et_piscibus - prop(a, productio_animalium_terrestrium, a_production_of_animals_whose_life_is_more_perfect_than_that_of_fishes),
        terrena_animalia_vocat_animam_viventem - prop(a, a_production_of_animals_whose_life_is_more_perfect_than_that_of_fishes, fittingly_described_by_the_words_let_the_earth_bring_forth_the_living_creature) ],
      prop(a, productio_animalium_terrestrium, fittingly_described_by_the_words_let_the_earth_bring_forth_the_living_creature)).
%   Ad 2: "cattle" are the domestic animals, "beasts" the wild, and
%   "creeping things" those without feet or with short ones; and since
%   some, as deer and goats, fall under none of these, "quadrupeds" is
%   added to include them.  Or else "quadrupeds" is put first as the
%   genus, and the others added as its species.
ratio(st(i, 72, 1), ad(2),
      [ ut_etiam_ista_comprehenderentur_addidit_quadrupedia - prop(a, enumeratio_quadrupedum, an_addition_to_include_animals_falling_under_none_of_these_classes),
        additio_ut_comprehendantur_convenienter_facta - prop(a, an_addition_to_include_animals_falling_under_none_of_these_classes, fittingly_made),
        additio_non_est_divisio_generis_contra_speciem - prop(e, an_addition_to_include_animals_falling_under_none_of_these_classes, a_division_of_a_genus_against_its_species) ],
      prop(a, enumeratio_quadrupedum, fittingly_made)).
%   Ad 3: in the other animals and the plants genus and species are
%   mentioned to signify the generation of like from like; for man this
%   was not needed, since what was said of the others can be understood
%   of him; or because animals and plants are produced according to
%   their kind, as far removed from the divine likeness, while man is
%   made to the image and likeness of God.
ratio(st(i, 72, 1), ad(3),
      [ ut_designaret_generationes_similium_ex_similibus - prop(a, productio_animalium_terrestrium, a_production_whose_mention_of_genus_and_species_denotes_the_generation_of_like_from_like),
        in_aliis_mentionem_fecit_de_genere_et_specie - prop(a, a_production_whose_mention_of_genus_and_species_denotes_the_generation_of_like_from_like, fittingly_described_with_mention_of_genus_and_species) ],
      prop(a, productio_animalium_terrestrium, fittingly_described_with_mention_of_genus_and_species)).
%   Ad 4: God's blessing gives the power to multiply by generation; given
%   to the birds and fishes, which come first, it is understood of the
%   land animals and need not be repeated.  It is repeated for man for a
%   special reason, the number of the elect, and lest anyone say there
%   is sin in begetting children.
ratio(st(i, 72, 1), ad(4),
      [ non_fuit_necessarium_repeti_sed_intelligitur - prop(a, productio_animalium_terrestrium, a_production_in_which_the_blessing_given_to_birds_and_fishes_is_understood),
        benedictio_intellecta_non_indiget_repeti - prop(e, a_production_in_which_the_blessing_given_to_birds_and_fishes_is_understood, needing_to_be_expressly_said_to_be_blessed),
        terrestria_similiora_homini_conceditur - prop(a, productio_animalium_terrestrium, a_production_of_animals_more_like_man_than_birds_and_fishes) ],
      prop(e, productio_animalium_terrestrium, needing_to_be_expressly_said_to_be_blessed)).
%   Ad 5: since the generation of one thing is the corruption of
%   another, the generation of the nobler from the corruption of the
%   less noble is not against the first institution; so the animals
%   generated from the corruption of inanimate things or of plants could
%   be generated then; those generated from the corruption of animals,
%   only in potency.
ratio(st(i, 72, 1), ad(5),
      [ animalia_quae_generantur_ex_corruptione_inanimatorum - prop(a, productio_animalium_ex_corruptione_inanimatorum, a_generation_of_animals_from_putrefaction),
        ex_corruptione_ignobiliorum_generantur_nobiliora - prop(a, productio_animalium_ex_corruptione_inanimatorum, a_generation_of_the_nobler_from_the_corruption_of_the_less_noble),
        non_repugnat_primae_rerum_institutioni - prop(a, a_generation_of_the_nobler_from_the_corruption_of_the_less_noble, fitting_to_the_first_institution_of_things) ],
      prop(a, productio_animalium_ex_corruptione_inanimatorum, fitting_to_the_first_institution_of_things)).
%   Ad 6: as the unskilled man in a workshop thinks the tools needless
%   or harmful (Augustine), so some find fault with many things in the
%   world whose causes they do not see; for though not needed for our
%   house, by them the integrity of the universe is completed.  And man
%   before sin would have used the things of the world in order, so that
%   the poisonous animals would not have harmed him.
ratio(st(i, 72, 1), ad(6),
      [ eis_completur_universitatis_integritas - prop(a, productio_animalium_venenosorum, a_production_of_things_completing_the_integrity_of_the_universe),
        quod_complet_integritatem_universi_convenienter_factum - prop(a, a_production_of_things_completing_the_integrity_of_the_universe, fittingly_made_before_sin) ],
      prop(a, productio_animalium_venenosorum, fittingly_made_before_sin)).

solutio(st(i, 72, 1), 1, distinguo(terrestria_animalia_non_sunt_ipsa_anima_vivens, sensus(proprie_ut_sint_ipsa_anima_vivens), sensus(quasi_animae_dominantes_corporibus_propter_perfectionem_vitae))).
solutio(st(i, 72, 1), 2, nego(iumenta_et_bestiae_sub_quadrupedibus_computantur)).
solutio(st(i, 72, 1), 3, nego(sicut_alia_animalia_ita_et_homo)).
solutio(st(i, 72, 1), 4, nego(multo_fortius_benedici_debuit)).
solutio(st(i, 72, 1), 5, distinguo(corruptio_non_convenit_primae_institutioni, sensus(de_generatione_ex_corruptione_animalium), sensus(de_generatione_nobiliorum_ex_corruptione_ignobiliorum))).
solutio(st(i, 72, 1), 6, distinguo(quaedam_animalia_sunt_venenosa_et_homini_noxia, sensus(post_peccatum_hominis), sensus(ante_peccatum_cum_homo_ordinate_usus_fuisset_rebus_mundi))).

st_cite(recte_dicitur_anima_vivens_de_eo_quod_est_ipsa_anima, '(implicitum:) convenienter dicitur, producat terra animam viventem, tantum de iis quae sunt ipsa anima vivens; sicut enim aves et pisces habent viventem animam, ita etiam et animalia terrestria', '(implicitum:) the words, Let the earth bring forth the living creature, are fitting only of what are themselves living souls; for as birds and fishes have a living soul, so also have land animals').
st_cite(terrestria_animalia_non_sunt_ipsa_anima_vivens, 'non autem terrestria animalia sunt ipsa anima vivens', 'but these animals are not themselves living souls').
st_cite(iumenta_et_bestiae_sub_quadrupedibus_computantur, 'sed iumenta et bestiae sub quadrupedibus computantur', 'but beasts and cattle are quadrupeds').
st_cite(genus_non_debet_dividi_contra_speciem, 'genus non debet dividi contra speciem ... Inconvenienter ergo quadrupedia connumerantur iumentis et bestiis', 'a genus ought not to be opposed to its species ... Therefore quadrupeds ought not to be enumerated as a class with beasts and cattle').
st_cite(in_factione_hominis_non_fit_mentio_de_genere, 'sed in factione hominis non fit mentio de suo genere vel specie', 'but in the making of man nothing is said of his genus and species').
st_cite(sicut_alia_animalia_ita_et_homo, 'sicut alia animalia sunt in determinato genere et specie, ita et homo ... Ergo nec in productione aliorum animalium debuit fieri mentio de genere vel specie', 'as animals belong to a determinate genus and species, so also does man ... and therefore nothing ought to have been said about them in the production of other animals').
st_cite(animalia_terrestria_magis_similia_homini, 'animalia terrestria magis sunt similia homini, qui a Deo dicitur benedici, quam aves et pisces', 'land animals are more like man, whom God is recorded to have blessed, than are birds and fishes').
st_cite(multo_fortius_benedici_debuit, 'cum igitur aves et pisces dicantur benedici, multo fortius hoc dici debuit de aliis animalibus', 'but as birds and fishes are said to be blessed, this should have been said, with much more reason, of the other animals as well').
st_cite(quaedam_animalia_generantur_ex_putrefactione, 'quaedam animalia generantur ex putrefactione, quae est corruptio quaedam', 'certain animals are generated from putrefaction, which is a kind of corruption').
st_cite(corruptio_non_convenit_primae_institutioni, 'corruptio autem non convenit primae institutioni rerum', 'but corruption is repugnant to the first founding of the world').
st_cite(quaedam_animalia_sunt_venenosa_et_homini_noxia, 'quaedam animalia sunt venenosa et homini noxia', 'certain animals are poisonous, and injurious to man').
st_cite(nihil_debuit_esse_homini_nocivum_ante_peccatum, 'nihil autem debuit esse homini nocivum ante peccatum', 'but there ought to have been nothing injurious to man before man sinned').
st_cite(in_contrarium_sufficit_auctoritas_scripturae_de_animalibus, 'in contrarium sufficit auctoritas Scripturae', 'suffices the authority of Scripture').
st_cite(in_sexto_die_ornatur_ultimum_corpus, 'ita in sexto die ornatur ultimum corpus, scilicet terra, per productionem animalium terrestrium', 'so the sixth day, on which the lowest body, or the earth, is adorned by the production of land animals').
st_cite(sicut_in_die_quinto_ornatur_medium_corpus, 'sicut in die quinto ornatur medium corpus, et respondet secundae diei', 'as on the fifth day the intermediate body, namely, the water, is adorned, and thus that day corresponds to the second day').
st_cite(utrobique_fit_mentio_de_terra, 'unde utrobique fit mentio de terra', 'hence the earth is mentioned in both places').
st_cite(respondet_tertiae_diei, 'ita in sexto die ornatur ultimum corpus ... et respondet tertiae diei', 'so the sixth day ... corresponds to the third day').
st_cite(perfectiora_sunt_terrestria_avibus_et_piscibus, 'inter animalia vero, perfectiora sunt, communiter loquendo, terrestria avibus et piscibus ... propter distinctionem membrorum, et perfectionem generationis', 'but amongst animals, those that live on land are, generally speaking, more perfect than birds and fishes ... because their limbs are more distinct and their generation of a higher order').
st_cite(terrena_animalia_vocat_animam_viventem, 'sed terrena animalia vocat animam viventem, propter perfectionem vitae in eis, ac si pisces sint corpora habentia aliquid animae, terrestria vero animalia, propter perfectionem vitae, sint quasi animae dominantes corporibus', 'whereas it does call land animals living creatures on account of their more perfect life, and seems to imply that fishes are merely bodies having in them something of a soul, whilst land animals, from the higher perfection of their life, are, as it were, living souls with bodies subject to them').
st_cite(ut_etiam_ista_comprehenderentur_addidit_quadrupedia, 'sed quia sunt quaedam animalia quae sub nullo horum comprehenduntur, ut cervi et capreae, ut etiam ista comprehenderentur, addidit quadrupedia', 'but since certain animals, as deer and goats, seem to fall under none of these classes, the word quadrupeds is added').
st_cite(additio_ut_comprehendantur_convenienter_facta, '(implicitum:) convenienter additur quod comprehendit animalia sub nullo horum comprehensa', '(implicitum:) what is added to include animals falling under none of these classes is fittingly added').
st_cite(additio_non_est_divisio_generis_contra_speciem, '(implicitum:) quod additur ut comprehendantur animalia sub nullo horum comprehensa, non dividitur ut genus contra suas species', '(implicitum:) what is added to include animals falling under none of these classes is not a genus opposed to its species').
st_cite(ut_designaret_generationes_similium_ex_similibus, 'in aliis animalibus et plantis mentionem fecit de genere et specie, ut designaret generationes similium ex similibus', 'in other animals, and in plants, mention is made of genus and species, to denote the generation of like from like').
st_cite(in_aliis_mentionem_fecit_de_genere_et_specie, '(implicitum:) convenienter fit mentio de genere et specie ubi designatur generatio similium ex similibus. In homine autem non fuit necessarium ut hoc diceretur, quia quod praemissum fuit de aliis, etiam de homine intelligi potest', '(implicitum:) genus and species are fittingly mentioned where the generation of like from like is denoted. But it was unnecessary to do so in the case of man, as what had already been said of other creatures might be understood of him').
st_cite(non_fuit_necessarium_repeti_sed_intelligitur, 'benedictio Dei dat virtutem multiplicandi per generationem. Et ideo quod positum est in avibus et piscibus, quae primo occurrunt, non fuit necessarium repeti in terrenis animalibus, sed intelligitur', 'the blessing of God gives power to multiply by generation, and, having been mentioned in the preceding account of the making of birds and fishes, could be understood of the beasts of the earth, without requiring to be repeated').
st_cite(benedictio_intellecta_non_indiget_repeti, '(implicitum:) ubi benedictio avibus et piscibus data intelligitur, non oportet expresse dici benedici', '(implicitum:) where the blessing given to birds and fishes is understood, it need not be expressly said that there is a blessing').
st_cite(terrestria_similiora_homini_conceditur, '(implicitum:) animalia terrestria magis sunt similia homini quam aves et pisces', '(implicitum:) land animals are more like man than are birds and fishes').
st_cite(animalia_quae_generantur_ex_corruptione_inanimatorum, 'unde animalia quae generantur ex corruptione rerum inanimatarum vel plantarum, potuerunt tunc generari', 'hence animals generated from the corruption of inanimate things, or of plants, may have been generated then').
st_cite(ex_corruptione_ignobiliorum_generantur_nobiliora, 'cum generatio unius sit corruptio alterius, quod ex corruptione ignobiliorum generentur nobiliora', 'since the generation of one thing is the corruption of another ... that from the corruption of the less perfect the more perfect should be generated').
st_cite(non_repugnat_primae_rerum_institutioni, 'quod ex corruptione ignobiliorum generentur nobiliora, non repugnat primae rerum institutioni', 'it was not incompatible with the first formation of things, that from the corruption of the less perfect the more perfect should be generated').
st_cite(eis_completur_universitatis_integritas, 'multa enim, etsi domui nostrae non sunt necessaria, eis tamen completur universitatis integritas', 'for though not required for the furnishing of our house, these things are necessary for the perfection of the universe').
st_cite(quod_complet_integritatem_universi_convenienter_factum, '(implicitum:) quod universitatis integritatem complet, convenienter in prima rerum institutione factum est; homo autem ante peccatum ordinate fuisset usus rebus mundi. Unde animalia venenosa ei noxia non fuissent', '(implicitum:) what completes the perfection of the universe was fittingly made at the first founding of things; and, since man before he sinned would have used the things of this world conformably to the order designed, poisonous animals would not have injured him').
