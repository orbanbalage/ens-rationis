/*  summa/prima_pars/q089.pl -- I q.89, the knowledge of the separated
    soul.

    De cognitione animae separatae: the soul separated from the body
    understands, by turning to what is simply intelligible (a.1); it
    understands separate substances, other souls perfectly and the
    angels imperfectly (a.2); it knows natural things only in a common
    and confused way (a.3); it knows some singulars, not all (a.4); the
    habit of knowledge acquired here remains in it as it is in the
    intellect (a.5), and so does its act, though in another mode (a.6);
    local distance does not impede its knowledge (a.7); and the souls of
    the dead do not know by natural knowledge what passes here, though
    the blessed who see God more probably do (a.8).  Texts are in
    summa/data/prima_pars/q089.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum anima separata aliquid intelligere possit.

conclusio(st(i, 89, 1), prop(a, anima_separata_a_corpore, understanding_by_turning_to_what_is_simply_intelligible)).
conclusio(st(i, 89, 1), prop(a, anima_separata_a_corpore, understanding_something)).
conclusio(st(i, 89, 1), prop(a, anima_humana, united_to_the_body_for_its_own_good)).

ratio(st(i, 89, 1), obj(1),
      [ omnia_interiora_hominis_corrumpuntur_per_mortem - prop(a, anima_separata_a_corpore, having_all_the_interior_principles_of_man_corrupted),
        intelligere_corrumpitur_interius_quodam_corrupto - prop(e, having_all_the_interior_principles_of_man_corrupted, understanding_something) ],
      prop(e, anima_separata_a_corpore, understanding_something)).
ratio(st(i, 89, 1), obj(2),
      [ morte_totaliter_sensus_et_imaginatio_corrumpuntur - prop(a, anima_separata_a_corpore, having_sense_and_imagination_destroyed),
        anima_impeditur_ab_intelligendo_per_ligamentum_sensus - prop(e, having_sense_and_imagination_destroyed, understanding_something) ],
      prop(e, anima_separata_a_corpore, understanding_something)).
ratio(st(i, 89, 1), obj(3),
      [ si_anima_separata_intelligit_oportet_quod_per_aliquas_species_intelligat - if(prop(e, anima_separata_a_corpore, understanding_naturally_by_divinely_infused_species), prop(e, anima_separata_a_corpore, understanding_something)),
        neque_per_species_divinitus_influxas_haec_enim_cognitio_non_esset_naturalis - prop(e, anima_separata_a_corpore, understanding_naturally_by_divinely_infused_species) ],
      prop(e, anima_separata_a_corpore, understanding_something)).
ratio(st(i, 89, 1), sed_contra,
      [ contingit_autem_ipsam_separari - prop(a, anima_separata_a_corpore, separable_from_the_body),
        si_non_est_aliqua_operationum_animae_propria_non_contingit_ipsam_separari - prop(a, separable_from_the_body, having_a_proper_operation_and_above_all_understanding),
        intelligit_ergo_sine_corpore_existens - prop(a, having_a_proper_operation_and_above_all_understanding, understanding_something) ],
      prop(a, anima_separata_a_corpore, understanding_something)).
%   The mode of operation follows the mode of being: the soul has one
%   mode of being when united to the body, another when separated, its
%   nature remaining the same; separated, it understands by turning to
%   what is simply intelligible, as other separate substances do.
ratio(st(i, 89, 1), respondeo(1),
      [ habet_anima_alium_modum_essendi_cum_fuerit_a_corpore_separata - prop(a, anima_separata_a_corpore, having_the_mode_of_being_of_a_soul_separated_from_the_body),
        modus_operandi_sequitur_modum_essendi - prop(a, having_the_mode_of_being_of_a_soul_separated_from_the_body, understanding_by_turning_to_what_is_simply_intelligible) ],
      prop(a, anima_separata_a_corpore, understanding_by_turning_to_what_is_simply_intelligible)).
ratio(st(i, 89, 1), respondeo(2),
      [ tamen_esse_potest_separata_et_alium_modum_intelligendi_habere - prop(a, anima_separata_a_corpore, understanding_by_turning_to_what_is_simply_intelligible),
        qui_intelligit_per_conversionem_ad_intelligibilia_aliquid_intelligit - prop(a, understanding_by_turning_to_what_is_simply_intelligible, understanding_something) ],
      prop(a, anima_separata_a_corpore, understanding_something)).
%   The further difficulty: the nobler mode would have been imperfect
%   for the soul, the lowest of intellectual substances, giving it only
%   a confused and general knowledge; so it is for the soul's good that
%   it is united to the body and understands by the phantasms.
ratio(st(i, 89, 1), respondeo(3),
      [ inter_substantias_intellectuales_infimas_esse_animas_humanas - prop(a, anima_humana, lowest_among_intellectual_substances_and_needing_the_body_for_proper_knowledge),
        propter_melius_animae_est_ut_corpori_uniatur - prop(a, lowest_among_intellectual_substances_and_needing_the_body_for_proper_knowledge, united_to_the_body_for_its_own_good) ],
      prop(a, anima_humana, united_to_the_body_for_its_own_good)).
%   Ad 3: the separated soul understands by species participated from
%   the influence of the divine light, as other separate substances do,
%   though in a lower way; and this knowledge is natural, for God is the
%   author of the influx of natural light as well as of grace.
ratio(st(i, 89, 1), ad(3),
      [ per_species_ex_influentia_divini_luminis_participatas - prop(a, anima_separata_a_corpore, understanding_by_species_participated_from_the_influence_of_the_divine_light),
        deus_est_auctor_non_solum_gratuiti_luminis_sed_etiam_naturalis - prop(a, understanding_by_species_participated_from_the_influence_of_the_divine_light, understanding_naturally_by_divinely_infused_species) ],
      prop(a, anima_separata_a_corpore, understanding_naturally_by_divinely_infused_species)).

%   Ad 1: the Philosopher speaks on the supposition that understanding
%   is a movement of the conjunct, or of the mode of understanding by
%   turning to the phantasms; and the second objection proceeds of the
%   same mode (ad 2).
solutio(st(i, 89, 1), 1, distinguo(intelligere_corrumpitur_interius_quodam_corrupto, sensus(de_modo_intelligendi_per_conversionem_ad_phantasmata), sensus(de_intelligere_simpliciter))).
solutio(st(i, 89, 1), 2, distinguo(anima_impeditur_ab_intelligendo_per_ligamentum_sensus, sensus(de_modo_intelligendi_per_conversionem_ad_phantasmata), sensus(de_intelligere_simpliciter))).
solutio(st(i, 89, 1), 3, nego(neque_per_species_divinitus_influxas_haec_enim_cognitio_non_esset_naturalis)).

st_cite(omnia_interiora_hominis_corrumpuntur_per_mortem, 'sed omnia interiora hominis corrumpuntur per mortem', 'but by death all human interior principles are corrupted').
st_cite(intelligere_corrumpitur_interius_quodam_corrupto, 'dicit enim philosophus, in I de anima, quod intelligere corrumpitur, interius quodam corrupto', 'for the Philosopher says (De Anima i, 4) that "the understanding is corrupted together with its interior principle"').
st_cite(morte_totaliter_sensus_et_imaginatio_corrumpuntur, 'sed morte totaliter sensus et imaginatio corrumpuntur', 'but death destroys the senses and imagination').
st_cite(anima_impeditur_ab_intelligendo_per_ligamentum_sensus, 'anima humana impeditur ab intelligendo per ligamentum sensus, et perturbata imaginatione', 'the human soul is hindered from understanding when the senses are tied, and by a distracted imagination').
st_cite(si_anima_separata_intelligit_oportet_quod_per_aliquas_species_intelligat, 'si anima separata intelligit, oportet quod per aliquas species intelligat. Sed non intelligit per species innatas ... neque per species quas abstrahat a rebus ... neque etiam per species prius abstractas, et in anima conservatas', 'if the separated soul can understand, this must be by means of some species. But it does not understand by means of innate species ... nor does it understand by species abstracted from things ... nor does it understand by means of species, formerly abstracted and retained in the soul').
st_cite(neque_per_species_divinitus_influxas_haec_enim_cognitio_non_esset_naturalis, 'neque etiam per species intelligibiles divinitus influxas, haec enim cognitio non esset naturalis, de qua nunc agitur, sed gratiae', 'nor does it understand by means of intelligible species divinely infused, for such knowledge would not be natural, such as we treat of now, but the effect of grace').
st_cite(contingit_autem_ipsam_separari, 'contingit autem ipsam separari', 'but the soul is separated from the body').
st_cite(si_non_est_aliqua_operationum_animae_propria_non_contingit_ipsam_separari, 'philosophus dicit, in I de anima, quod si non est aliqua operationum animae propria, non contingit ipsam separari', 'the Philosopher says (De Anima i, 1), "If the soul had no proper operation, it could not be separated from the body"').
st_cite(intelligit_ergo_sine_corpore_existens, 'ergo habet aliquam operationem propriam; et maxime eam quae est intelligere', 'therefore it has a proper operation and above all, that which consists in intelligence').
st_cite(habet_anima_alium_modum_essendi_cum_fuerit_a_corpore_separata, 'habet autem anima alium modum essendi cum unitur corpori, et cum fuerit a corpore separata, manente tamen eadem animae natura', 'now the soul has one mode of being when in the body, and another when apart from it, its nature remaining always the same').
st_cite(modus_operandi_sequitur_modum_essendi, 'cum nihil operetur nisi inquantum est actu, modus operandi uniuscuiusque rei sequitur modum essendi ipsius ... cum autem fuerit a corpore separata, competit ei modus intelligendi per conversionem ad ea quae sunt intelligibilia simpliciter, sicut et aliis substantiis separatis', 'as nothing acts except so far as it is actual, the mode of action in every agent follows from its mode of existence ... but when it is separated from the body, it has a mode of understanding, by turning to simply intelligible objects, as is proper to other separate substances').
st_cite(tamen_esse_potest_separata_et_alium_modum_intelligendi_habere, 'et tamen esse potest separata, et alium modum intelligendi habere', 'nevertheless it is possible for it to exist apart from the body, and also to understand in another way').
st_cite(qui_intelligit_per_conversionem_ad_intelligibilia_aliquid_intelligit, '(implicitum:) quod intelligit per conversionem ad intelligibilia simpliciter, aliquid intelligit', '(implicit:) what understands by turning to simply intelligible objects understands something').
st_cite(inter_substantias_intellectuales_infimas_esse_animas_humanas, 'manifestum est autem inter substantias intellectuales, secundum naturae ordinem, infimas esse animas humanas ... ad hoc ergo quod perfectam et propriam cognitionem de rebus habere possent, sic naturaliter sunt institutae ut corporibus uniantur', 'now it is clear that in the natural order human souls hold the lowest place among intellectual substances ... therefore to make it possible for human souls to possess perfect and proper knowledge, they were so made that their nature required them to be joined to bodies').
st_cite(propter_melius_animae_est_ut_corpori_uniatur, 'sic ergo patet quod propter melius animae est ut corpori uniatur, et intelligat per conversionem ad phantasmata', 'it is clear then that it was for the soul''s good that it was united to a body, and that it understands by turning to the phantasms').
st_cite(per_species_ex_influentia_divini_luminis_participatas, 'sed per species ex influentia divini luminis participatas, quarum anima fit particeps sicut et aliae substantiae separatae, quamvis inferiori modo', 'but the soul in that state understands by means of participated species arising from the influence of the Divine light, shared by the soul as by other separate substances; though in a lesser degree').
st_cite(deus_est_auctor_non_solum_gratuiti_luminis_sed_etiam_naturalis, 'nec tamen propter hoc cognitio non est naturalis, quia Deus est auctor non solum influentiae gratuiti luminis, sed etiam naturalis', 'nor is this way of knowledge unnatural, for God is the author of the influx of both of the light of grace and of the light of nature').

%   ================================================================
%   a.2  Utrum anima separata intelligat substantias separatas.

%   By natural knowledge; of the knowledge of glory there is another
%   account.
conclusio(st(i, 89, 2), prop(a, anima_separata_a_corpore, understanding_separate_substances)).
conclusio(st(i, 89, 2), prop(a, anima_separata_a_corpore, knowing_other_separated_souls_perfectly)).
conclusio(st(i, 89, 2), prop(a, anima_separata_a_corpore, knowing_the_angels_imperfectly)).

ratio(st(i, 89, 2), obj(1),
      [ perfectior_est_anima_corpori_coniuncta - prop(a, anima_separata_a_corpore, less_perfect_than_the_soul_joined_to_the_body),
        anima_coniuncta_corpori_non_intelligit_substantias_separatas - prop(e, less_perfect_than_the_soul_joined_to_the_body, understanding_separate_substances) ],
      prop(e, anima_separata_a_corpore, understanding_separate_substances)).
ratio(st(i, 89, 2), obj(2),
      [ omne_quod_cognoscitur_vel_per_sui_praesentiam_vel_per_suam_speciem - prop(a, understanding_separate_substances, knowing_them_by_their_presence_or_by_species_abstracted_from_them),
        nihil_illabitur_animae_nisi_solus_deus - prop(e, anima_separata_a_corpore, knowing_them_by_their_presence_or_by_species_abstracted_from_them) ],
      prop(e, anima_separata_a_corpore, understanding_separate_substances)).
ratio(st(i, 89, 2), obj(3),
      [ ex_sola_sua_separatione_consequitur_felicitatem - if(prop(a, anima_separata_a_corpore, understanding_separate_substances), prop(a, anima_separata_a_corpore, attaining_happiness_by_its_separation_alone)),
        quod_est_inconveniens_felicitas_ex_sola_separatione - prop(e, anima_separata_a_corpore, attaining_happiness_by_its_separation_alone) ],
      prop(e, anima_separata_a_corpore, understanding_separate_substances)).
ratio(st(i, 89, 2), sed_contra,
      [ dives_in_inferno_vidit_lazarum_et_abraham - prop(a, anima_separata_a_corpore, knowing_other_separated_souls),
        ergo_vident_etiam_daemones_et_angelos - prop(a, knowing_other_separated_souls, understanding_separate_substances) ],
      prop(a, anima_separata_a_corpore, understanding_separate_substances)).
%   As our mind knows incorporeal things by knowing itself, so the
%   separated soul: separated, it understands itself by itself; and
%   every separate substance understands what is above and below it
%   after the mode of its own substance.
ratio(st(i, 89, 2), respondeo(1),
      [ anima_separata_seipsam_per_seipsam_intelliget - prop(a, anima_separata_a_corpore, understanding_itself_by_itself),
        commune_omni_substantiae_separatae_quod_intelligat_quod_est_supra_et_infra_se - prop(a, understanding_itself_by_itself, understanding_separate_substances) ],
      prop(a, anima_separata_a_corpore, understanding_separate_substances)).
ratio(st(i, 89, 2), respondeo(2),
      [ modus_substantiae_animae_separatae_est_conformis_modo_aliarum_animarum - prop(a, anima_separata_a_corpore, of_a_mode_of_substance_conformed_to_that_of_other_separated_souls),
        de_aliis_animabus_separatis_perfectam_cognitionem_habet - prop(a, of_a_mode_of_substance_conformed_to_that_of_other_separated_souls, knowing_other_separated_souls_perfectly) ],
      prop(a, anima_separata_a_corpore, knowing_other_separated_souls_perfectly)).
ratio(st(i, 89, 2), respondeo(3),
      [ modus_substantiae_animae_separatae_est_infra_modum_substantiae_angelicae - prop(a, anima_separata_a_corpore, of_a_mode_of_substance_below_that_of_the_angels),
        de_angelis_imperfectam_et_deficientem_cognitionem_habet - prop(a, of_a_mode_of_substance_below_that_of_the_angels, knowing_the_angels_imperfectly) ],
      prop(a, anima_separata_a_corpore, knowing_the_angels_imperfectly)).
%   Ad 2: the separated soul understands the angels by likenesses
%   divinely impressed, neither by their presence nor by species
%   abstracted from them.
ratio(st(i, 89, 2), ad(2),
      [ anima_separata_intelligit_angelos_per_similitudines_divinitus_impressas - prop(e, anima_separata_a_corpore, knowing_them_by_their_presence_or_by_species_abstracted_from_them),
        quae_tamen_deficiunt_a_perfecta_repraesentatione_eorum - prop(a, anima_separata_a_corpore, understanding_separate_substances) ],
      prop(o, understanding_separate_substances, knowing_them_by_their_presence_or_by_species_abstracted_from_them)).
%   Ad 3: man's ultimate happiness is in the knowledge of God alone, seen
%   only by grace; and the separated soul does not understand the other
%   separate substances perfectly by natural knowledge.
ratio(st(i, 89, 2), ad(3),
      [ anima_separata_naturali_cognitione_non_perfecte_eas_intelligit - prop(e, anima_separata_a_corpore, understanding_separate_substances_perfectly_by_natural_knowledge) ],
      prop(e, anima_separata_a_corpore, understanding_separate_substances_perfectly_by_natural_knowledge)).

%   Ad 1: the separated soul is less perfect as to the nature it shares
%   with the body, but freer to understand, being no longer hindered by
%   the weight and care of the body.
solutio(st(i, 89, 2), 1, distinguo(perfectior_est_anima_corpori_coniuncta, sensus(quantum_ad_naturam_qua_communicat_cum_natura_corporis), sensus(quantum_ad_libertatem_intelligendi))).
solutio(st(i, 89, 2), 2, nego(omne_quod_cognoscitur_vel_per_sui_praesentiam_vel_per_suam_speciem)).
solutio(st(i, 89, 2), 3, nego(ex_sola_sua_separatione_consequitur_felicitatem)).

st_cite(perfectior_est_anima_corpori_coniuncta, 'perfectior enim est anima corpori coniuncta, quam a corpore separata, cum anima sit naturaliter pars humanae naturae; quaelibet autem pars perfectior est in suo toto', 'for the soul is more perfect when joined to the body than when existing apart from it, being an essential part of human nature; and every part of a whole is more perfect when it exists in that whole').
st_cite(anima_coniuncta_corpori_non_intelligit_substantias_separatas, 'sed anima coniuncta corpori non intelligit substantias separatas, ut supra habitum est. Ergo multo minus cum fuerit a corpore separata', 'but the soul in the body does not understand separate substances as shown above. Therefore much less is it able to do so when apart from the body').
st_cite(omne_quod_cognoscitur_vel_per_sui_praesentiam_vel_per_suam_speciem, 'omne quod cognoscitur, vel cognoscitur per sui praesentiam, vel per suam speciem', 'whatever is known is known either by its presence or by its species').
st_cite(nihil_illabitur_animae_nisi_solus_deus, 'sed substantiae separatae non possunt cognosci ab anima per suam praesentiam, quia nihil illabitur animae nisi solus Deus. Neque etiam per aliquas species quas anima ab Angelo abstrahere possit, quia Angelus simplicior est quam anima', 'but separate substances cannot be known to the soul by their presence, for God alone can enter into the soul; nor by means of species abstracted by the soul from an angel, for an angel is more simple than a soul').
st_cite(ex_sola_sua_separatione_consequitur_felicitatem, 'quidam philosophi posuerunt in cognitione separatarum substantiarum consistere ultimam hominis felicitatem. Si ergo anima separata potest intelligere substantias separatas, ex sola sua separatione consequitur felicitatem', 'some philosophers said that the ultimate happiness of man consists in the knowledge of separate substances. If, therefore, the separated soul can understand separate substances, its happiness would be secured by its separation alone').
st_cite(quod_est_inconveniens_felicitas_ex_sola_separatione, 'quod est inconveniens', 'which cannot be reasonably be said').
st_cite(dives_in_inferno_vidit_lazarum_et_abraham, 'animae separatae cognoscunt alias animas separatas; sicut dives in Inferno positus vidit Lazarum et Abraham, Luc. XVI', 'souls apart from the body know other separated souls; as we see in the case of the rich man in hell, who saw Lazarus and Abraham (Lk. 16:23)').
st_cite(ergo_vident_etiam_daemones_et_angelos, '(implicitum:) quae cognoscunt alias animas separatas, vident etiam et Daemones et Angelos', '(implicit:) souls that know other separated souls see the devils and the angels as well').
st_cite(anima_separata_seipsam_per_seipsam_intelliget, 'sed cum fuerit a corpore separata, intelliget non convertendo se ad phantasmata, sed ad ea quae sunt secundum se intelligibilia, unde seipsam per seipsam intelliget', 'when, however, it is separated from the body, it understands no longer by turning to phantasms, but by turning to simply intelligible objects; hence in that state it understands itself through itself').
st_cite(commune_omni_substantiae_separatae_quod_intelligat_quod_est_supra_et_infra_se, 'est autem commune omni substantiae separatae quod intelligat id quod est supra se, et id quod est infra se, per modum suae substantiae', 'now, every separate substance "understands what is above itself and what is below itself, according to the mode of its substance"').
st_cite(modus_substantiae_animae_separatae_est_conformis_modo_aliarum_animarum, 'modus autem substantiae animae separatae est infra modum substantiae angelicae, sed est conformis modo aliarum animarum separatarum', 'and the mode of existence of a separated soul is inferior to that of an angel, but is the same as that of other separated souls').
st_cite(de_aliis_animabus_separatis_perfectam_cognitionem_habet, 'et ideo de aliis animabus separatis perfectam cognitionem habet', 'therefore the soul apart from the body has perfect knowledge of other separated souls').
st_cite(modus_substantiae_animae_separatae_est_infra_modum_substantiae_angelicae, 'modus autem substantiae animae separatae est infra modum substantiae angelicae', 'and the mode of existence of a separated soul is inferior to that of an angel').
st_cite(de_angelis_imperfectam_et_deficientem_cognitionem_habet, 'de Angelis autem imperfectam et deficientem, loquendo de cognitione naturali animae separatae', 'but it has an imperfect and defective knowledge of the angels so far as its natural knowledge is concerned').
st_cite(anima_separata_intelligit_angelos_per_similitudines_divinitus_impressas, 'anima separata intelligit Angelos per similitudines divinitus impressas', 'the separated soul understands the angels by means of divinely impressed ideas').
st_cite(quae_tamen_deficiunt_a_perfecta_repraesentatione_eorum, 'quae tamen deficiunt a perfecta repraesentatione eorum, propter hoc quod animae natura est inferior quam Angeli', 'which, however, fail to give perfect knowledge of them, forasmuch as the nature of the soul is inferior to that of an angel').
st_cite(anima_separata_naturali_cognitione_non_perfecte_eas_intelligit, 'in cognitione substantiarum separatarum non quarumcumque, consistit ultima hominis felicitas, sed solius Dei, qui non potest videri nisi per gratiam ... sed anima separata naturali cognitione non perfecte eas intelligit', 'man''s ultimate happiness consists not in the knowledge of any separate substances; but in the knowledge of God, Who is seen only by grace ... but the separated soul does not understand them perfectly').

%   ================================================================
%   a.3  Utrum anima separata omnia naturalia cognoscat.

conclusio(st(i, 89, 3), prop(e, anima_separata_a_corpore, knowing_all_natural_things_perfectly)).
conclusio(st(i, 89, 3), prop(a, anima_separata_a_corpore, having_a_common_and_confused_knowledge_of_all_natural_things)).

ratio(st(i, 89, 3), obj(1),
      [ in_substantiis_separatis_sunt_rationes_omnium_rerum_naturalium - prop(a, knowing_the_separate_substances, knowing_all_natural_things_perfectly),
        animae_separatae_cognoscunt_substantias_separatas - prop(a, anima_separata_a_corpore, knowing_the_separate_substances) ],
      prop(a, anima_separata_a_corpore, knowing_all_natural_things_perfectly)).
ratio(st(i, 89, 3), obj(2),
      [ qui_intelligit_magis_intelligibile_multo_magis_minus_intelligibile - prop(a, understanding_the_greatest_of_intelligible_things, knowing_all_natural_things_perfectly),
        anima_separata_intelligit_substantias_separatas_quae_sunt_maxima_intelligibilium - prop(a, anima_separata_a_corpore, understanding_the_greatest_of_intelligible_things) ],
      prop(a, anima_separata_a_corpore, knowing_all_natural_things_perfectly)).
%   The sed contra has two arguments; both conclude what St Thomas
%   holds, and their premisses are corrected in ad 3 (Isidore speaks of
%   the future) and ad 4 (study gives proper and perfect knowledge, the
%   separated soul's is confused).  The first is encoded.
ratio(st(i, 89, 3), sed_contra,
      [ in_daemonibus_magis_viget_naturalis_cognitio_quam_in_anima_separata - prop(a, anima_separata_a_corpore, weaker_in_natural_knowledge_than_the_demons),
        daemones_non_omnia_naturalia_cognoscunt - prop(e, weaker_in_natural_knowledge_than_the_demons, knowing_all_natural_things_perfectly) ],
      prop(e, anima_separata_a_corpore, knowing_all_natural_things_perfectly)).
%   The separated soul understands by species from the divine light, as
%   the angels do; but its nature is below the angel's, to whom this
%   mode of knowing is connatural, and so it receives through them no
%   perfect knowledge, but a common and confused one.
ratio(st(i, 89, 3), respondeo(1),
      [ natura_animae_est_infra_naturam_angeli_cui_iste_modus_est_connaturalis - prop(a, anima_separata_a_corpore, receiving_species_from_the_divine_light_with_a_nature_below_the_angels),
        anima_separata_per_huiusmodi_species_non_accipit_perfectam_rerum_cognitionem - prop(e, receiving_species_from_the_divine_light_with_a_nature_below_the_angels, knowing_all_natural_things_perfectly) ],
      prop(e, anima_separata_a_corpore, knowing_all_natural_things_perfectly)).
ratio(st(i, 89, 3), respondeo(2),
      [ sicut_angeli_ad_perfectam_ita_animae_separatae_ad_imperfectam_cognitionem - prop(a, anima_separata_a_corpore, standing_to_imperfect_knowledge_as_the_angels_to_perfect),
        angeli_cognoscunt_omnia_naturalia_unde_et_animae_separatae_communem_et_confusam - prop(a, standing_to_imperfect_knowledge_as_the_angels_to_perfect, having_a_common_and_confused_knowledge_of_all_natural_things) ],
      prop(a, anima_separata_a_corpore, having_a_common_and_confused_knowledge_of_all_natural_things)).
%   Ad 1: not even the angel knows all natural things by its substance,
%   but by species; so it does not follow that the soul knows them all
%   because it knows separate substances after a fashion.
ratio(st(i, 89, 3), ad(1),
      [ non_sequitur_quod_anima_cognoscat_omnia_naturalia - prop(e, anima_separata_a_corpore, knowing_all_natural_things_perfectly),
        quia_cognoscit_quoquo_modo_substantiam_separatam - prop(a, anima_separata_a_corpore, knowing_the_separate_substances) ],
      prop(o, knowing_the_separate_substances, knowing_all_natural_things_perfectly)).

solutio(st(i, 89, 3), 1, nego(in_substantiis_separatis_sunt_rationes_omnium_rerum_naturalium)).
%   Ad 2: as it does not understand separate substances perfectly, so
%   neither does it know all natural things perfectly.
solutio(st(i, 89, 3), 2, distinguo(anima_separata_intelligit_substantias_separatas_quae_sunt_maxima_intelligibilium, sensus(non_perfecte), sensus(perfecte))).

st_cite(in_substantiis_separatis_sunt_rationes_omnium_rerum_naturalium, 'in substantiis enim separatis sunt rationes omnium rerum naturalium', 'for the types of all natural things exist in separate substances').
st_cite(animae_separatae_cognoscunt_substantias_separatas, 'sed animae separatae cognoscunt substantias separatas', 'therefore, as separated souls know separate substances').
st_cite(qui_intelligit_magis_intelligibile_multo_magis_minus_intelligibile, 'qui intelligit magis intelligibile, multo magis potest intelligere minus intelligibile', 'whoever understands the greater intelligible, will be able much more to understand the lesser intelligible').
st_cite(anima_separata_intelligit_substantias_separatas_quae_sunt_maxima_intelligibilium, 'sed anima separata intelligit substantias separatas, quae sunt maxima intelligibilium', 'but the separated soul understands immaterial substances, which are in the highest degree of intelligibility').
st_cite(in_daemonibus_magis_viget_naturalis_cognitio_quam_in_anima_separata, 'in Daemonibus magis viget naturalis cognitio quam in anima separata', 'the devils have greater natural knowledge than the separated soul').
st_cite(daemones_non_omnia_naturalia_cognoscunt, 'sed Daemones non omnia naturalia cognoscunt; sed multa addiscunt per longi temporis experientiam, ut Isidorus dicit', 'yet they do not know all natural things, but have to learn many things by long experience, as Isidore says').
st_cite(natura_animae_est_infra_naturam_angeli_cui_iste_modus_est_connaturalis, 'anima separata intelligit per species quas recipit ex influentia divini luminis, sicut et Angeli, sed tamen, quia natura animae est infra naturam Angeli, cui iste modus cognoscendi est connaturalis', 'the separated soul, like the angels, understands by means of species, received from the influence of the Divine light. Nevertheless, as the soul by nature is inferior to an angel, to whom this kind of knowledge is natural').
st_cite(anima_separata_per_huiusmodi_species_non_accipit_perfectam_rerum_cognitionem, 'anima separata per huiusmodi species non accipit perfectam rerum cognitionem, sed quasi in communi et confusam', 'the soul apart from the body through such species does not receive perfect knowledge, but only a general and confused kind of knowledge').
st_cite(sicut_angeli_ad_perfectam_ita_animae_separatae_ad_imperfectam_cognitionem, 'sicut igitur se habent Angeli ad perfectam cognitionem rerum naturalium per huiusmodi species, ita animae separatae ad imperfectam et confusam', 'separated souls, therefore, have the same relation through such species to imperfect and confused knowledge of natural things as the angels have to the perfect knowledge thereof').
st_cite(angeli_cognoscunt_omnia_naturalia_unde_et_animae_separatae_communem_et_confusam, 'Angeli autem per huiusmodi species cognoscunt cognitione perfecta omnia naturalia ... unde et animae separatae de omnibus naturalibus cognitionem habent, non certam et propriam, sed communem et confusam', 'now angels through such species know all natural things perfectly ... hence it follows that separated souls know all natural things not with a certain and proper knowledge, but in a general and confused manner').
st_cite(non_sequitur_quod_anima_cognoscat_omnia_naturalia, 'nec ipse Angelus per suam substantiam cognoscit omnia naturalia, sed per species quasdam ... et ideo non propter hoc sequitur quod anima cognoscat omnia naturalia', 'even an angel does not understand all natural things through his substance, but through certain species ... so it does not follow that the soul knows all natural things').
st_cite(quia_cognoscit_quoquo_modo_substantiam_separatam, 'quia cognoscit quoquo modo substantiam separatam', 'because it knows separate substances after a fashion').

%   ================================================================
%   a.4  Utrum anima separata cognoscat singularia.

conclusio(st(i, 89, 4), prop(a, anima_separata_a_corpore, knowing_some_singulars)).
conclusio(st(i, 89, 4), prop(e, anima_separata_a_corpore, knowing_all_singulars)).

ratio(st(i, 89, 4), obj(1),
      [ nulla_potentia_cognoscitiva_remanet_in_anima_separata_nisi_intellectus - prop(a, anima_separata_a_corpore, having_no_cognitive_power_but_the_intellect),
        intellectus_non_est_cognoscitivus_singularium - prop(e, having_no_cognitive_power_but_the_intellect, knowing_some_singulars) ],
      prop(e, anima_separata_a_corpore, knowing_some_singulars)).
ratio(st(i, 89, 4), obj(2),
      [ magis_est_determinata_cognitio_qua_cognoscitur_aliquid_in_singulari - prop(a, knowing_some_singulars, having_determinate_knowledge_of_the_species_of_natural_things),
        anima_separata_non_habet_determinatam_cognitionem_de_speciebus - prop(e, anima_separata_a_corpore, having_determinate_knowledge_of_the_species_of_natural_things) ],
      prop(e, anima_separata_a_corpore, knowing_some_singulars)).
ratio(st(i, 89, 4), obj(3),
      [ si_cognoscit_singularia_pari_ratione_omnia_cognosceret - if(prop(a, anima_separata_a_corpore, knowing_some_singulars), prop(a, anima_separata_a_corpore, knowing_all_singulars)),
        non_cognoscit_omnia_singularia - prop(e, anima_separata_a_corpore, knowing_all_singulars) ],
      prop(e, anima_separata_a_corpore, knowing_some_singulars)).
ratio(st(i, 89, 4), sed_contra,
      [ habeo_quinque_fratres - prop(a, anima_separata_a_corpore, knowing_some_singulars) ],
      prop(a, anima_separata_a_corpore, knowing_some_singulars)).
%   The second way of understanding, by species infused by God, which
%   are participated likenesses of the divine essence, cause of both
%   universal and individual principles.
ratio(st(i, 89, 4), respondeo(1),
      [ alius_modus_intelligendi_est_per_influentiam_specierum_a_deo - prop(a, anima_separata_a_corpore, understanding_by_species_infused_by_god),
        per_istum_modum_intellectus_potest_singularia_cognoscere - prop(a, understanding_by_species_infused_by_god, knowing_some_singulars) ],
      prop(a, anima_separata_a_corpore, knowing_some_singulars)).
%   Its knowledge by these species is confused, and extends only to the
%   singulars to which it is determined by former knowledge, affection,
%   natural relation or divine ordination.
ratio(st(i, 89, 4), respondeo(2),
      [ animae_separatae_cognoscunt_solum_singularia_ad_quae_determinantur - prop(a, anima_separata_a_corpore, knowing_only_the_singulars_to_which_it_is_in_some_way_determined),
        animae_separatae_aliqua_singularia_cognoscunt_sed_non_omnia - prop(e, knowing_only_the_singulars_to_which_it_is_in_some_way_determined, knowing_all_singulars) ],
      prop(e, anima_separata_a_corpore, knowing_all_singulars)).
%   Ad 3: the separated soul is not related equally to all singulars.
ratio(st(i, 89, 4), ad(3),
      [ anima_separata_non_se_habet_aequaliter_ad_omnia_singularia - prop(e, anima_separata_a_corpore, related_equally_to_all_singulars) ],
      prop(e, anima_separata_a_corpore, related_equally_to_all_singulars)).

%   Ad 1: the intellect does not know singulars by way of abstraction,
%   and the separated soul does not understand so.
solutio(st(i, 89, 4), 1, distinguo(intellectus_non_est_cognoscitivus_singularium, sensus(per_viam_abstractionis), sensus(per_influentiam_specierum_a_deo))).
%   Ad 2: its knowledge is determined to the species or individuals to
%   which it has some determinate relation.
solutio(st(i, 89, 4), 2, distinguo(anima_separata_non_habet_determinatam_cognitionem_de_speciebus, sensus(de_omnibus_speciebus_rerum_naturalium), sensus(de_illis_ad_quae_habet_aliquam_determinatam_habitudinem))).
solutio(st(i, 89, 4), 3, nego(si_cognoscit_singularia_pari_ratione_omnia_cognosceret)).

st_cite(nulla_potentia_cognoscitiva_remanet_in_anima_separata_nisi_intellectus, 'nulla enim potentia cognoscitiva remanet in anima separata nisi intellectus', 'for no cognitive power besides the intellect remains in the separated soul').
st_cite(intellectus_non_est_cognoscitivus_singularium, 'sed intellectus non est cognoscitivus singularium', 'but the intellect cannot know singulars').
st_cite(magis_est_determinata_cognitio_qua_cognoscitur_aliquid_in_singulari, 'magis est determinata cognitio qua cognoscitur aliquid in singulari, quam illa qua cognoscitur aliquid in universali', 'the knowledge of the singular is more determinate than knowledge of the universal').
st_cite(anima_separata_non_habet_determinatam_cognitionem_de_speciebus, 'sed anima separata non habet determinatam cognitionem de speciebus rerum naturalium', 'but the separated soul has no determinate knowledge of the species of natural things').
st_cite(si_cognoscit_singularia_pari_ratione_omnia_cognosceret, 'si cognoscit singularia, et non per sensum, pari ratione omnia singularia cognosceret', 'if it knew the singulars, yet not by sense, for the same reason it would know all singulars').
st_cite(non_cognoscit_omnia_singularia, 'sed non cognoscit omnia singularia', 'but it does not know all singulars').
st_cite(habeo_quinque_fratres, 'dives in Inferno positus dixit, habeo quinque fratres, ut habetur Luc. XVI', 'the rich man in hell said: "I have five brethren" (Lk. 16:28)').
st_cite(alius_modus_intelligendi_est_per_influentiam_specierum_a_deo, 'alius modus intelligendi est per influentiam specierum a Deo', 'the other way of understanding is by the infusion of species by God').
st_cite(per_istum_modum_intellectus_potest_singularia_cognoscere, 'et per istum modum intellectus potest singularia cognoscere ... ita substantiae separatae per species, quae sunt quaedam participatae similitudines illius divinae essentiae, possunt singularia cognoscere', 'and in that way it is possible for the intellect to know singulars ... so likewise separate substances can know singulars by species which are a kind of participated similitude of the Divine Essence').
st_cite(animae_separatae_cognoscunt_solum_singularia_ad_quae_determinantur, 'animae vero separatae non possunt cognoscere per huiusmodi species nisi solum singularia illa ad quae quodammodo determinantur, vel per praecedentem cognitionem, vel per aliquam affectionem, vel per naturalem habitudinem, vel per divinam ordinationem', 'whereas separated souls by these species know only those singulars to which they are determined by former knowledge in this life, or by some affection, or by natural aptitude, or by the disposition of the Divine order').
st_cite(animae_separatae_aliqua_singularia_cognoscunt_sed_non_omnia, 'animae separatae aliqua singularia cognoscunt, sed non omnia, etiam quae sunt praesentia', 'separated souls know some singulars, but not all, not even all present singulars').
st_cite(anima_separata_non_se_habet_aequaliter_ad_omnia_singularia, 'anima separata non se habet aequaliter ad omnia singularia, sed ad quaedam habet aliquam habitudinem quam non habet ad alia', 'the separated soul has not the same relation to all singulars, but one relation to some, and another to others').

%   ================================================================
%   a.5  Utrum habitus scientiae hic acquisitae remaneat in anima
%   separata.

%   As far as the habit is in the intellect; what it has in the lower
%   sensitive powers does not remain.
conclusio(st(i, 89, 5), prop(a, habitus_scientiae_hic_acquisitae, remaining_in_the_separated_soul)).

ratio(st(i, 89, 5), obj(1),
      [ scientia_destruetur - prop(e, habitus_scientiae_hic_acquisitae, remaining_in_the_separated_soul) ],
      prop(e, habitus_scientiae_hic_acquisitae, remaining_in_the_separated_soul)).
ratio(st(i, 89, 5), obj(2),
      [ sequeretur_quod_aliqui_minus_boni_essent_potiores_aliquibus_magis_bonis - if(prop(a, habitus_scientiae_hic_acquisitae, remaining_in_the_separated_soul), prop(a, habitus_scientiae_hic_acquisitae, making_some_less_good_excel_some_better_in_the_future_state)),
        quod_videtur_inconveniens_minus_bonos_esse_potiores - prop(e, habitus_scientiae_hic_acquisitae, making_some_less_good_excel_some_better_in_the_future_state) ],
      prop(e, habitus_scientiae_hic_acquisitae, remaining_in_the_separated_soul)).
ratio(st(i, 89, 5), obj(3),
      [ sequetur_quod_duae_erunt_formae_unius_speciei_in_eodem_subiecto - if(prop(a, habitus_scientiae_hic_acquisitae, remaining_in_the_separated_soul), prop(a, habitus_scientiae_hic_acquisitae, of_one_species_with_the_knowledge_infused_in_the_same_subject)),
        quod_est_impossibile_duas_formas_unius_speciei - prop(e, habitus_scientiae_hic_acquisitae, of_one_species_with_the_knowledge_infused_in_the_same_subject) ],
      prop(e, habitus_scientiae_hic_acquisitae, remaining_in_the_separated_soul)).
ratio(st(i, 89, 5), obj(4),
      [ ab_aegritudine_quandoque_corrumpitur_scientia - prop(a, habitus_scientiae_hic_acquisitae, corruptible_by_sickness_or_the_like),
        nulla_est_ita_fortis_immutatio_sicut_quae_est_per_mortem - prop(e, corruptible_by_sickness_or_the_like, remaining_in_the_separated_soul) ],
      prop(e, habitus_scientiae_hic_acquisitae, remaining_in_the_separated_soul)).
ratio(st(i, 89, 5), sed_contra,
      [ discamus_in_terris_quorum_scientia_nobis_perseveret_in_caelo - prop(a, habitus_scientiae_hic_acquisitae, remaining_in_the_separated_soul) ],
      prop(a, habitus_scientiae_hic_acquisitae, remaining_in_the_separated_soul)).
%   The habit is partly in the sensitive powers, partly in the
%   intellect, principally and formally in the intellect; there it can
%   be corrupted neither by the corruption of its subject, the intellect
%   being incorruptible, nor by a contrary, since forgetfulness and
%   deception have no place in the separated soul.
ratio(st(i, 89, 5), respondeo,
      [ scientia_est_in_intellectu_qui_est_locus_specierum - prop(a, habitus_scientiae_hic_acquisitae, in_the_intellect_principally_and_formally),
        neque_per_corruptionem_subiecti_neque_per_contrarium_corrumpi_potest - prop(a, in_the_intellect_principally_and_formally, corrupted_neither_by_the_corruption_of_its_subject_nor_by_a_contrary),
        habitus_scientiae_secundum_quod_est_in_intellectu_manet_in_anima_separata - prop(a, corrupted_neither_by_the_corruption_of_its_subject_nor_by_a_contrary, remaining_in_the_separated_soul) ],
      prop(a, habitus_scientiae_hic_acquisitae, remaining_in_the_separated_soul)).
%   Ad 2: as a less good man may exceed a better in bodily stature,
%   nothing prevents a less good man from having in the future a habit
%   of knowledge a better man has not; though this is of almost no
%   moment beside the other prerogatives of the better.
ratio(st(i, 89, 5), ad(2),
      [ nihil_prohibet_aliquem_minus_bonum_habere_aliquem_scientiae_habitum - prop(a, habitus_scientiae_hic_acquisitae, making_some_less_good_excel_some_better_in_the_future_state) ],
      prop(a, habitus_scientiae_hic_acquisitae, making_some_less_good_excel_some_better_in_the_future_state)).
%   Ad 3: the two kinds of knowledge are not of one species.
ratio(st(i, 89, 5), ad(3),
      [ utraque_scientia_non_est_unius_rationis - prop(e, habitus_scientiae_hic_acquisitae, of_one_species_with_the_knowledge_infused_in_the_same_subject) ],
      prop(e, habitus_scientiae_hic_acquisitae, of_one_species_with_the_knowledge_infused_in_the_same_subject)).

%   Ad 1: the Apostle speaks of knowledge as to the act of knowing, not
%   as to the habit: "now I know in part".
solutio(st(i, 89, 5), 1, distinguo(scientia_destruetur, sensus(quantum_ad_cognitionis_actum), sensus(quantum_ad_habitum))).
solutio(st(i, 89, 5), 2, nego(quod_videtur_inconveniens_minus_bonos_esse_potiores)).
solutio(st(i, 89, 5), 3, nego(sequetur_quod_duae_erunt_formae_unius_speciei_in_eodem_subiecto)).
%   Ad 4: the argument proceeds of the corruption of knowledge as to
%   what it has on the part of the sensitive powers.
solutio(st(i, 89, 5), 4, distinguo(ab_aegritudine_quandoque_corrumpitur_scientia, sensus(quantum_ad_id_quod_habet_ex_parte_sensitivarum_virium), sensus(quantum_ad_id_quod_habet_in_ipso_intellectu))).

st_cite(scientia_destruetur, 'dicit enim apostolus, I ad Cor. XIII, scientia destruetur', 'for the Apostle says: "Knowledge shall be destroyed" (1 Cor. 13:8)').
st_cite(sequeretur_quod_aliqui_minus_boni_essent_potiores_aliquibus_magis_bonis, 'quidam minus boni in hoc mundo scientia pollent, aliis magis bonis carentibus scientia. Si ergo habitus scientiae permaneret etiam post mortem in anima, sequeretur quod aliqui minus boni etiam in futuro statu essent potiores aliquibus magis bonis', 'some in this world who are less good enjoy knowledge denied to others who are better. If, therefore, the habit of knowledge remained in the soul after death, it would follow that some who are less good would, even in the future life, excel some who are better').
st_cite(quod_videtur_inconveniens_minus_bonos_esse_potiores, 'quod videtur inconveniens', 'which seems unreasonable').
st_cite(sequetur_quod_duae_erunt_formae_unius_speciei_in_eodem_subiecto, 'animae separatae habebunt scientiam per influentiam divini luminis. Si igitur scientia hic acquisita in anima separata remaneat, sequetur quod duae erunt formae unius speciei in eodem subiecto', 'separated souls will possess knowledge by influence of the Divine light. Supposing, therefore, that knowledge here acquired remained in the separated soul, it would follow that two forms of the same species would co-exist in the same subject').
st_cite(quod_est_impossibile_duas_formas_unius_speciei, 'quod est impossibile', 'which cannot be').
st_cite(ab_aegritudine_quandoque_corrumpitur_scientia, 'habitus est qualitas difficile mobilis; sed ab aegritudine, vel ab aliquo huiusmodi, quandoque corrumpitur scientia', 'a habit is a quality hard to remove: yet sometimes knowledge is destroyed by sickness or the like').
st_cite(nulla_est_ita_fortis_immutatio_sicut_quae_est_per_mortem, 'sed nulla est ita fortis immutatio in hac vita, sicut immutatio quae est per mortem', 'but in this life there is no change so thorough as death').
st_cite(discamus_in_terris_quorum_scientia_nobis_perseveret_in_caelo, 'Hieronymus dicit, in epistola ad Paulinum, discamus in terris, quorum scientia nobis perseveret in caelo', 'Jerome says (Ep. liii, ad Paulinum), "Let us learn on earth that kind of knowledge which will remain with us in heaven"').
st_cite(scientia_est_in_intellectu_qui_est_locus_specierum, 'quia scientia est in intellectu, qui est locus specierum, ut dicitur in III de anima; oportet quod habitus scientiae hic acquisitae partim sit in praedictis viribus sensitivis, et partim in ipso intellectu ... sicut actus intellectus principaliter quidem et formaliter est in ipso intellectu ... idem etiam dicendum est de habitu', 'since knowledge resides in the intellect, which is "the abode of species," as the Philosopher says (De Anima iii, 4), the habit of knowledge here acquired must be partly in the aforesaid sensitive powers and partly in the intellect ... as the intellectual act resides chiefly and formally in the intellect itself ... the same distinction is to be applied to habit').
st_cite(neque_per_corruptionem_subiecti_neque_per_contrarium_corrumpi_potest, 'manifestum est autem quod per corruptionem subiecti, scientia quae est in intellectu humano, corrumpi non potest, cum intellectus sit incorruptibilis ... similiter etiam nec per contrarium corrumpi possunt species intelligibiles quae sunt in intellectu possibili, quia intentioni intelligibili nihil est contrarium', 'now it is evident that human knowledge is not corrupted through corruption of the subject, for the intellect is an incorruptible faculty ... neither can the intelligible species in the passive intellect be corrupted by their contrary; for there is no contrary to intelligible "intentions"').
st_cite(habitus_scientiae_secundum_quod_est_in_intellectu_manet_in_anima_separata, 'sed hoc non habet locum in anima separata. Unde dicendum est quod habitus scientiae, secundum quod est in intellectu manet in anima separata', 'but these have no place in the separated soul. Therefore we must conclude that the habit of knowledge, so far as it is in the intellect, remains in the separated soul').
st_cite(nihil_prohibet_aliquem_minus_bonum_habere_aliquem_scientiae_habitum, 'sicut secundum staturam corporis aliquis minus bonus erit maior aliquo magis bono; ita nihil prohibet aliquem minus bonum habere aliquem scientiae habitum in futuro, quem non habet aliquis magis bonus', 'as a less good man may exceed a better man in bodily stature, so the same kind of man may have a habit of knowledge in the future life which a better man may not have').
st_cite(utraque_scientia_non_est_unius_rationis, 'utraque scientia non est unius rationis', 'these two kinds of knowledge are not of the same species').

%   ================================================================
%   a.6  Utrum actus scientiae hic acquisitae maneat in anima separata.

conclusio(st(i, 89, 6), prop(a, anima_separata_a_corpore, having_the_act_of_knowledge_acquired_here)).
conclusio(st(i, 89, 6), prop(e, anima_separata_a_corpore, using_the_knowledge_acquired_here_by_turning_to_the_phantasms)).

ratio(st(i, 89, 6), obj(1),
      [ considerare_ea_quae_prius_aliquis_novit_est_reminisci - prop(a, having_the_act_of_knowledge_acquired_here, remembering),
        corrupto_corpore_anima_neque_reminiscitur_neque_amat - prop(e, anima_separata_a_corpore, remembering) ],
      prop(e, anima_separata_a_corpore, having_the_act_of_knowledge_acquired_here)).
ratio(st(i, 89, 6), obj(2),
      [ species_intelligibiles_non_erunt_potentiores_in_anima_separata - if(prop(e, intellectus_noster_in_praesenti_vita, understanding_by_intelligible_species_without_turning_to_the_phantasms), prop(e, anima_separata_a_corpore, having_the_act_of_knowledge_acquired_here)),
        per_species_non_possumus_intelligere_nisi_convertendo_nos_super_phantasmata - prop(e, intellectus_noster_in_praesenti_vita, understanding_by_intelligible_species_without_turning_to_the_phantasms) ],
      prop(e, anima_separata_a_corpore, having_the_act_of_knowledge_acquired_here)).
ratio(st(i, 89, 6), obj(3),
      [ tales_actus_non_competunt_animae_separatae - if(prop(a, habitus_scientiae_hic_acquisitae, producing_only_acts_of_an_intellect_turning_to_the_phantasms), prop(e, anima_separata_a_corpore, having_the_act_of_knowledge_acquired_here)),
        habitus_similes_actus_reddunt_actibus_per_quos_acquiruntur - prop(a, habitus_scientiae_hic_acquisitae, producing_only_acts_of_an_intellect_turning_to_the_phantasms) ],
      prop(e, anima_separata_a_corpore, having_the_act_of_knowledge_acquired_here)).
ratio(st(i, 89, 6), sed_contra,
      [ recordare_quia_recepisti_bona_in_vita_tua - prop(a, anima_separata_a_corpore, having_the_act_of_knowledge_acquired_here) ],
      prop(a, anima_separata_a_corpore, having_the_act_of_knowledge_acquired_here)).
%   The species of an act comes from the object through the species,
%   its mode from the power of the agent: the intelligible species
%   remain in the separated soul (a.5), so it can understand what it
%   understood before; but its state is not the same, so not in the
%   same mode, by turning to the phantasms.
ratio(st(i, 89, 6), respondeo(1),
      [ species_intelligibiles_manent_in_anima_separata - prop(a, anima_separata_a_corpore, retaining_the_intelligible_species_acquired_here),
        species_actus_consideratur_ex_obiecto_per_speciem - prop(a, retaining_the_intelligible_species_acquired_here, having_the_act_of_knowledge_acquired_here) ],
      prop(a, anima_separata_a_corpore, having_the_act_of_knowledge_acquired_here)).
ratio(st(i, 89, 6), respondeo(2),
      [ status_animae_separatae_non_est_idem_sicut_modo_est - prop(a, anima_separata_a_corpore, in_another_state_than_in_this_life),
        modus_actus_pensatur_ex_virtute_agentis - prop(e, in_another_state_than_in_this_life, using_the_knowledge_acquired_here_by_turning_to_the_phantasms) ],
      prop(e, anima_separata_a_corpore, using_the_knowledge_acquired_here_by_turning_to_the_phantasms)).
%   Ad 2: the different mode of understanding comes from the different
%   state of the soul, not from a different power of the species.
ratio(st(i, 89, 6), ad(2),
      [ diversus_modus_intelligendi_provenit_ex_diverso_statu_animae - prop(a, anima_separata_a_corpore, understanding_in_another_mode_from_its_different_state) ],
      prop(a, anima_separata_a_corpore, understanding_in_another_mode_from_its_different_state)).
%   Ad 3: the acts that cause a habit are like the acts the habit causes
%   in species, not in mode.
ratio(st(i, 89, 6), ad(3),
      [ actus_similes_quantum_ad_speciem_non_quantum_ad_modum - prop(e, habitus_scientiae_hic_acquisitae, producing_only_acts_of_an_intellect_turning_to_the_phantasms) ],
      prop(e, habitus_scientiae_hic_acquisitae, producing_only_acts_of_an_intellect_turning_to_the_phantasms)).

%   Ad 1: the Philosopher speaks of remembrance as memory belongs to the
%   sensitive part, not as memory is in a way in the intellect.
solutio(st(i, 89, 6), 1, distinguo(corrupto_corpore_anima_neque_reminiscitur_neque_amat, sensus(secundum_quod_memoria_pertinet_ad_partem_sensitivam), sensus(secundum_quod_memoria_est_quodammodo_in_intellectu))).
solutio(st(i, 89, 6), 2, nego(species_intelligibiles_non_erunt_potentiores_in_anima_separata)).
solutio(st(i, 89, 6), 3, nego(habitus_similes_actus_reddunt_actibus_per_quos_acquiruntur)).

st_cite(considerare_ea_quae_prius_aliquis_novit_est_reminisci, 'sed considerare ea quae prius aliquis novit, est reminisci', 'but to consider what is previously known is an act of memory').
st_cite(corrupto_corpore_anima_neque_reminiscitur_neque_amat, 'dicit enim philosophus, in I de anima, quod corrupto corpore, anima neque reminiscitur neque amat', 'for the Philosopher says (De Anima i, 4), that when the body is corrupted, "the soul neither remembers nor loves"').
st_cite(species_intelligibiles_non_erunt_potentiores_in_anima_separata, 'species intelligibiles non erunt potentiores in anima separata quam sint in anima corpori unita ... ergo nec anima separata hoc poterit', 'intelligible species cannot have greater power in the separated soul than they have in the soul united to the body ... therefore the separated soul cannot do so').
st_cite(per_species_non_possumus_intelligere_nisi_convertendo_nos_super_phantasmata, 'sed per species intelligibiles non possumus modo intelligere, nisi convertendo nos super phantasmata', 'but in this life we cannot understand by intelligible species without turning to phantasms').
st_cite(tales_actus_non_competunt_animae_separatae, 'sed tales actus non competunt animae separatae', 'these acts, however, are not adapted to the separated soul').
st_cite(habitus_similes_actus_reddunt_actibus_per_quos_acquiruntur, 'philosophus dicit, in II Ethic., quod habitus similes actus reddunt actibus per quos acquiruntur. Sed habitus scientiae hic acquiritur per actus intellectus convertentis se supra phantasmata. Ergo non potest alios actus reddere', 'the Philosopher says (Ethic. ii, 1), that "habits produce acts similar to those whereby they are acquired." But the habit of knowledge is acquired here by acts of the intellect turning to phantasms: therefore it cannot produce any other acts').
st_cite(recordare_quia_recepisti_bona_in_vita_tua, 'Luc. XVI, dicitur ad divitem in Inferno positum, recordare quia recepisti bona in vita tua', 'it was said to Dives in hell (Lk. 16:25): "Remember thou didst receive good things in thy lifetime"').
st_cite(species_intelligibiles_manent_in_anima_separata, 'cum igitur species intelligibiles maneant in anima separata, sicut dictum est', 'therefore as the intelligible species remain in the separated soul').
st_cite(species_actus_consideratur_ex_obiecto_per_speciem, 'species quidem actus consideratur ex obiecto in quod actus cognoscitivae virtutis dirigitur per speciem, quae est obiecti similitudo ... sequitur quod secundum species intelligibiles hic acquisitas, anima separata intelligere possit quae prius intellexit', 'its species comes from the object, whereto the faculty of knowledge is directed by the (intelligible) species, which is the object''s similitude ... it follows that through the intelligible species acquired in this life the soul apart from the body can understand what it understood formerly').
st_cite(status_animae_separatae_non_est_idem_sicut_modo_est, 'status autem animae separatae non sit idem sicut modo est', 'and since the state of the separated soul is not the same as it is in this life').
st_cite(modus_actus_pensatur_ex_virtute_agentis, 'sed modus actus pensatur ex virtute agentis ... non tamen eodem modo, scilicet per conversionem ad phantasmata, sed per modum convenientem animae separatae', 'whereas the mode is gathered from the power of the agent ... but in a different way; not by turning to phantasms, but by a mode suited to a soul existing apart from the body').
st_cite(diversus_modus_intelligendi_provenit_ex_diverso_statu_animae, 'diversus modus intelligendi non provenit ex diversa virtute specierum, sed ex diverso statu animae intelligentis', 'the different mode of intelligence is produced by the different state of the intelligent soul; not by diversity of species').
st_cite(actus_similes_quantum_ad_speciem_non_quantum_ad_modum, 'actus per quos acquiritur habitus, sunt similes actibus quos habitus causant, quantum ad speciem actus, non autem quantum ad modum agendi', 'the acts which produce a habit are like the acts caused by that habit, in species, but not in mode').

%   ================================================================
%   a.7  Utrum distantia localis impediat cognitionem animae separatae.

conclusio(st(i, 89, 7), prop(e, distantia_localis, impeding_the_knowledge_of_the_separated_soul)).

ratio(st(i, 89, 7), obj(1),
      [ ergo_distantia_localis_impedit_cognitionem_animae_separatae - if(prop(a, animae_mortuorum, knowing_what_is_done_among_themselves_but_not_what_is_done_here), prop(a, distantia_localis, impeding_the_knowledge_of_the_separated_soul)),
        animae_mortuorum_ibi_sunt_ubi_ea_quae_hic_fiunt_scire_non_possunt - prop(a, animae_mortuorum, knowing_what_is_done_among_themselves_but_not_what_is_done_here) ],
      prop(a, distantia_localis, impeding_the_knowledge_of_the_separated_soul)).
ratio(st(i, 89, 7), obj(2),
      [ agilitas_motus_nihil_faceret_si_distantia_non_impediret - if(prop(a, daemones, telling_things_unknown_to_us_by_the_rapidity_of_their_movement), prop(a, distantia_localis, impeding_the_knowledge_of_the_separated_soul)),
        daemones_propter_celeritatem_motus_aliqua_nobis_ignota_denuntiant - prop(a, daemones, telling_things_unknown_to_us_by_the_rapidity_of_their_movement) ],
      prop(a, distantia_localis, impeding_the_knowledge_of_the_separated_soul)).
ratio(st(i, 89, 7), obj(3),
      [ sicut_distat_aliquis_secundum_locum_ita_secundum_tempus - if(prop(a, distantia_temporis, impeding_the_knowledge_of_the_separated_soul), prop(a, distantia_localis, impeding_the_knowledge_of_the_separated_soul)),
        distantia_temporis_impedit_non_enim_cognoscunt_futura - prop(a, distantia_temporis, impeding_the_knowledge_of_the_separated_soul) ],
      prop(a, distantia_localis, impeding_the_knowledge_of_the_separated_soul)).
ratio(st(i, 89, 7), sed_contra,
      [ dives_vidit_abraham_a_longe - prop(e, distantia_localis, impeding_the_knowledge_of_the_separated_soul) ],
      prop(e, distantia_localis, impeding_the_knowledge_of_the_separated_soul)).
%   Local distance would impede only if the separated soul knew
%   singulars by abstraction from sensibles, which is impossible, the
%   senses not remaining in it actually; it understands them by species
%   from the divine light, which is indifferent to near and distant.
ratio(st(i, 89, 7), respondeo,
      [ lumen_divinum_aequaliter_se_habet_ad_propinquum_et_distans - prop(a, distantia_localis, a_distance_to_which_the_divine_light_stands_equally),
        anima_separata_intelligit_singularia_per_influxum_specierum_ex_divino_lumine - prop(e, a_distance_to_which_the_divine_light_stands_equally, impeding_the_knowledge_of_the_separated_soul) ],
      prop(e, distantia_localis, impeding_the_knowledge_of_the_separated_soul)).
%   Ad 1: Augustine does not say that the dead cannot see what is done
%   here because they are there, as if local distance were the cause;
%   it may happen for another reason (a.8).
ratio(st(i, 89, 7), ad(1),
      [ hoc_potest_propter_aliquid_aliud_contingere - prop(a, animae_mortuorum, ignorant_of_what_is_done_here_for_another_cause_than_local_distance) ],
      prop(a, animae_mortuorum, ignorant_of_what_is_done_here_for_another_cause_than_local_distance)).
%   Ad 3: the future, distant in time, is not actual being and so not
%   knowable in itself; what is distant in place is actual and knowable
%   in itself.
ratio(st(i, 89, 7), ad(3),
      [ ea_quae_sunt_distantia_secundum_locum_sunt_entia_in_actu - prop(a, res_secundum_locum_distantes, beings_in_act_and_knowable_in_themselves) ],
      prop(a, res_secundum_locum_distantes, beings_in_act_and_knowable_in_themselves)).

solutio(st(i, 89, 7), 1, nego(ergo_distantia_localis_impedit_cognitionem_animae_separatae)).
%   Ad 2: Augustine speaks there according to the opinion that demons
%   have bodies naturally united to them, and so sensitive powers that
%   require a determinate distance; an opinion he recites rather than
%   asserts.
solutio(st(i, 89, 7), 2, distinguo(daemones_propter_celeritatem_motus_aliqua_nobis_ignota_denuntiant, sensus(secundum_opinionem_qua_daemones_habent_corpora_naturaliter_unita), sensus(secundum_veritatem))).
solutio(st(i, 89, 7), 3, nego(sicut_distat_aliquis_secundum_locum_ita_secundum_tempus)).

st_cite(ergo_distantia_localis_impedit_cognitionem_animae_separatae, '(implicitum:) si sciunt ea quae apud eos aguntur, non autem ea quae hic fiunt, distantia localis impedit cognitionem animae separatae', '(implicit:) if they know what is done among themselves and not what is done here, local distance impedes the knowledge in the separated soul').
st_cite(animae_mortuorum_ibi_sunt_ubi_ea_quae_hic_fiunt_scire_non_possunt, 'dicit enim Augustinus, in libro de cura pro mortuis agenda, quod animae mortuorum ibi sunt, ubi ea quae hic fiunt scire non possunt. Sciunt autem ea quae apud eos aguntur', 'for Augustine says (De Cura pro Mort. xiii), that "the souls of the dead are where they cannot know what is done here." But they know what is done among themselves').
st_cite(agilitas_motus_nihil_faceret_si_distantia_non_impediret, 'sed agilitas motus ad hoc nihil faceret, si distantia localis cognitionem Daemonis non impediret. Multo igitur magis distantia localis impedit cognitionem animae separatae, quae est inferior secundum naturam quam Daemon', 'but agility of movement would be useless in that respect unless their knowledge was impeded by local distance; which, therefore, is a much greater hindrance to the knowledge of the separated soul, whose nature is inferior to the demon''s').
st_cite(daemones_propter_celeritatem_motus_aliqua_nobis_ignota_denuntiant, 'Augustinus dicit, in libro de divinatione Daemonum, quod Daemones, propter celeritatem motus, aliqua nobis ignota denuntiant', 'Augustine says (De Divin. Daemon. iii), that "the demon''s rapidity of movement enables them to tell things unknown to us"').
st_cite(sicut_distat_aliquis_secundum_locum_ita_secundum_tempus, 'sicut distat aliquis secundum locum, ita secundum tempus ... ergo videtur quod etiam distantia secundum locum animae separatae cognitionem impediat', 'as there is distance of place, so is there distance of time ... therefore it seems that distance of place also impedes its knowledge').
st_cite(distantia_temporis_impedit_non_enim_cognoscunt_futura, 'sed distantia temporis impedit cognitionem animae separatae, non enim cognoscunt futura', 'but distance of time impedes knowledge in the separated soul, for the soul is ignorant of the future').
st_cite(dives_vidit_abraham_a_longe, 'dicitur Luc. XVI, quod dives cum esset in tormentis, elevans oculos suos, vidit Abraham a longe. Ergo distantia localis non impedit animae separatae cognitionem', 'it is written (Lk. 16:23), that Dives, "lifting up his eyes when he was in torment, saw Abraham afar off." Therefore local distance does not impede knowledge in the separated soul').
st_cite(lumen_divinum_aequaliter_se_habet_ad_propinquum_et_distans, 'quod quidem lumen aequaliter se habet ad propinquum et distans', 'which is indifferent to what is near or distant').
st_cite(anima_separata_intelligit_singularia_per_influxum_specierum_ex_divino_lumine, 'intelligit autem anima separata singularia per influxum specierum ex divino lumine ... unde distantia localis nullo modo impedit animae separatae cognitionem', 'but the soul when separated understands singulars by species derived from the Divine light ... hence knowledge in the separated soul is not hindered by local distance').
st_cite(hoc_potest_propter_aliquid_aliud_contingere, 'Augustinus non dicit quod propter hoc quod ibi sunt animae mortuorum, ea quae hic sunt videre non possunt, ut localis distantia huius ignorantiae causa esse credatur, sed hoc potest propter aliquid aliud contingere', 'Augustine says that the souls of the departed cannot see what is done here, not because they are ''there,'' as if impeded by local distance; but for some other cause').
st_cite(ea_quae_sunt_distantia_secundum_locum_sunt_entia_in_actu, 'futura, quae distant secundum tempus, non sunt entia in actu ... sed ea quae sunt distantia secundum locum, sunt entia in actu, et secundum se cognoscibilia', 'the future, which is distant in time, does not actually exist ... but what is locally distant exists actually, and is knowable in itself').

%   ================================================================
%   a.8  Utrum animae separatae cognoscant ea quae hic aguntur.

%   By natural knowledge.  The second conclusion is Gregory's opinion,
%   which St Thomas calls the more probable.
conclusio(st(i, 89, 8), prop(e, animae_mortuorum, knowing_what_passes_here)).
conclusio(st(i, 89, 8), prop(a, animae_sanctorum_deum_videntes, knowing_what_passes_here)).

ratio(st(i, 89, 8), obj(1),
      [ nisi_ea_cognoscerent_de_eis_curam_non_haberent - prop(a, caring_for_what_passes_here, knowing_what_passes_here),
        habeo_quinque_fratres_ut_testificetur_illis - prop(a, animae_mortuorum, caring_for_what_passes_here) ],
      prop(a, animae_mortuorum, knowing_what_passes_here)).
ratio(st(i, 89, 8), obj(2),
      [ hoc_non_esset_si_ea_quae_hic_sunt_non_cognoscerent - prop(a, appearing_to_the_living_and_telling_them_what_passes_here, knowing_what_passes_here),
        frequenter_mortui_vivis_apparent - prop(a, animae_mortuorum, appearing_to_the_living_and_telling_them_what_passes_here) ],
      prop(a, animae_mortuorum, knowing_what_passes_here)).
ratio(st(i, 89, 8), obj(3),
      [ impediretur_earum_cognitio_per_localem_distantiam - if(prop(e, animae_mortuorum, knowing_what_passes_here), prop(a, distantia_localis, impeding_the_knowledge_of_the_separated_soul)),
        quod_supra_negatum_est_distantiam_impedire - prop(e, distantia_localis, impeding_the_knowledge_of_the_separated_soul) ],
      prop(a, animae_mortuorum, knowing_what_passes_here)).
ratio(st(i, 89, 8), sed_contra,
      [ sive_fuerint_filii_eius_nobiles_sive_ignobiles_non_intelliget - prop(e, animae_mortuorum, knowing_what_passes_here) ],
      prop(e, animae_mortuorum, knowing_what_passes_here)).
%   The separated soul knows singulars by being in a way determined to
%   them; and the souls of the dead are by divine ordination and by
%   their mode of being separated from the converse of the living and
%   joined to that of spiritual substances.
ratio(st(i, 89, 8), respondeo(1),
      [ animae_mortuorum_segregatae_sunt_a_conversatione_viventium - prop(a, animae_mortuorum, separated_from_the_converse_of_the_living_by_divine_ordination_and_their_mode_of_being),
        unde_ea_quae_apud_nos_aguntur_ignorant - prop(e, separated_from_the_converse_of_the_living_by_divine_ordination_and_their_mode_of_being, knowing_what_passes_here) ],
      prop(e, animae_mortuorum, knowing_what_passes_here)).
%   Gregory's opinion, the more probable: the souls of the saints who
%   see God are equal to the angels, who know what passes among the
%   living.
ratio(st(i, 89, 8), respondeo(2),
      [ sunt_enim_angelis_aequales - prop(a, animae_sanctorum_deum_videntes, equal_to_the_angels),
        angeli_ea_quae_apud_vivos_aguntur_non_ignorant - prop(a, equal_to_the_angels, knowing_what_passes_here) ],
      prop(a, animae_sanctorum_deum_videntes, knowing_what_passes_here)).
%   Ad 1: the souls of the dead may care for the living though ignorant
%   of their state, as we care for the dead.
ratio(st(i, 89, 8), ad(1),
      [ animae_mortuorum_possunt_habere_curam_de_rebus_viventium - prop(a, animae_mortuorum, caring_for_what_passes_here),
        etiam_si_ignorent_eorum_statum - prop(e, animae_mortuorum, knowing_what_passes_here) ],
      prop(o, caring_for_what_passes_here, knowing_what_passes_here)).
%   Ad 2: the dead appear by God's special dispensation, or the
%   apparitions are wrought by angels good or bad, even without the
%   knowledge of the dead.
ratio(st(i, 89, 8), ad(2),
      [ mortui_viventibus_apparent_qualitercumque - prop(a, animae_mortuorum, appearing_to_the_living_and_telling_them_what_passes_here),
        apparitiones_fiunt_per_operationes_angelorum_etiam_ignorantibus_mortuis - prop(e, animae_mortuorum, knowing_what_passes_here) ],
      prop(o, appearing_to_the_living_and_telling_them_what_passes_here, knowing_what_passes_here)).
%   Ad 3: this ignorance comes not from local distance but from the
%   cause given.
ratio(st(i, 89, 8), ad(3),
      [ ignorantia_huiusmodi_non_contingit_ex_locali_distantia - prop(a, animae_mortuorum, ignorant_of_what_is_done_here_for_another_cause_than_local_distance) ],
      prop(a, animae_mortuorum, ignorant_of_what_is_done_here_for_another_cause_than_local_distance)).

solutio(st(i, 89, 8), 1, nego(nisi_ea_cognoscerent_de_eis_curam_non_haberent)).
solutio(st(i, 89, 8), 2, nego(hoc_non_esset_si_ea_quae_hic_sunt_non_cognoscerent)).
solutio(st(i, 89, 8), 3, nego(impediretur_earum_cognitio_per_localem_distantiam)).

st_cite(nisi_ea_cognoscerent_de_eis_curam_non_haberent, 'nisi enim ea cognoscerent, de eis curam non haberent', 'for otherwise they would have no care for it').
st_cite(habeo_quinque_fratres_ut_testificetur_illis, 'sed habent curam de his quae hic aguntur; secundum illud Luc. XVI, habeo quinque fratres, ut testificetur illis, ne et ipsi veniant in hunc locum tormentorum', 'as they have, according to what Dives said (Lk. 16:27,28), "I have five brethren... he may testify unto them, lest they also come into the place of torments"').
st_cite(hoc_non_esset_si_ea_quae_hic_sunt_non_cognoscerent, 'sed hoc non esset si ea quae hic sunt non cognoscerent', 'but this could not be unless they knew what takes place here').
st_cite(frequenter_mortui_vivis_apparent, 'frequenter mortui vivis apparent, vel dormientibus vel vigilantibus, et eos admonent de iis quae hic aguntur; sicut Samuel apparuit Sauli', 'the dead often appear to the living, asleep or awake, and tell them of what takes place there; as Samuel appeared to Saul').
st_cite(impediretur_earum_cognitio_per_localem_distantiam, 'animae separatae cognoscunt ea quae apud eas aguntur. Si ergo quae apud nos aguntur non cognoscerent, impediretur earum cognitio per localem distantiam', 'separated souls know what happens among themselves. If, therefore, they do not know what takes place among us, it must be by reason of local distance').
st_cite(quod_supra_negatum_est_distantiam_impedire, 'quod supra negatum est', 'which has been shown to be false').
st_cite(sive_fuerint_filii_eius_nobiles_sive_ignobiles_non_intelliget, 'dicitur Iob XIV, sive fuerint filii eius nobiles, sive ignobiles, non intelliget', 'it is written (Job 14:21): "He will not understand whether his children come to honor or dishonor"').
st_cite(animae_mortuorum_segregatae_sunt_a_conversatione_viventium, 'anima separata cognoscit singularia per hoc quod quodammodo determinata est ad illa ... animae autem mortuorum, secundum ordinationem divinam, et secundum modum essendi, segregatae sunt a conversatione viventium, et coniunctae conversationi spiritualium substantiarum quae sunt a corpore separatae', 'the separated soul has knowledge of singulars, by being in a way determined to them ... now the souls departed are in a state of separation from the living, both by Divine order and by their mode of existence, whilst they are joined to the world of incorporeal spiritual substances').
st_cite(unde_ea_quae_apud_nos_aguntur_ignorant, 'secundum naturalem cognitionem, de qua nunc hic agitur, animae mortuorum nesciunt quae hic aguntur ... unde ea quae apud nos aguntur ignorant', 'by natural knowledge, of which we are treating now, the souls of the dead do not know what passes on earth ... and hence they are ignorant of what goes on among us').
st_cite(sunt_enim_angelis_aequales, 'magis tamen videtur, secundum sententiam Gregorii, quod animae sanctorum Deum videntes, omnia praesentia quae hic aguntur cognoscant. Sunt enim Angelis aequales', 'his opinion, indeed, seems to be the more probable one—that the souls of the blessed who see God do know all that passes here. For they are equal to the angels').
st_cite(angeli_ea_quae_apud_vivos_aguntur_non_ignorant, 'de quibus etiam Augustinus asserit quod ea quae apud vivos aguntur non ignorant', 'of whom Augustine says that they know what happens among those living on earth').
st_cite(animae_mortuorum_possunt_habere_curam_de_rebus_viventium, 'animae mortuorum possunt habere curam de rebus viventium', 'the souls of the departed may care for the living').
st_cite(etiam_si_ignorent_eorum_statum, 'etiam si ignorent eorum statum; sicut nos curam habemus de mortuis, eis suffragia impendendo, quamvis eorum statum ignoremus', 'even if ignorant of their state; just as we care for the dead by pouring forth prayer on their behalf, though we are ignorant of their state').
st_cite(mortui_viventibus_apparent_qualitercumque, 'hoc quod mortui viventibus apparent qualitercumque, vel contingit per specialem Dei dispensationem', 'that the dead appear to the living in any way whatever is either by the special dispensation of God').
st_cite(apparitiones_fiunt_per_operationes_angelorum_etiam_ignorantibus_mortuis, 'vel huiusmodi apparitiones fiunt per operationes Angelorum bonorum vel malorum, etiam ignorantibus mortuis', 'or else such apparitions occur through the instrumentality of bad or good angels, without the knowledge of the departed').
st_cite(ignorantia_huiusmodi_non_contingit_ex_locali_distantia, 'ignorantia huiusmodi non contingit ex locali distantia, sed propter causam praedictam', 'this kind of ignorance does not proceed from the obstacle of local distance, but from the cause mentioned above').
