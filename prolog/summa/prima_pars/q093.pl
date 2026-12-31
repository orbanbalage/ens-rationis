/*  summa/prima_pars/q093.pl -- I q.93, the end or term of the
    production of man: the image of God.

    De fine sive termino productionis hominis: the image of God is in
    man, imperfectly (a.1); properly only in intellectual creatures
    (a.2); more in the angels than in man, simply (a.3); in every man,
    as to the image of creation (a.4); as to the Trinity of Persons too
    (a.5); in the mind only, elsewhere a trace (a.6); first in the
    soul's acts (a.7); by comparison with God as object (a.8); and
    likeness is fittingly distinguished from image (a.9).  Texts are in
    summa/data/prima_pars/q093.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum in homine sit imago Dei.

conclusio(st(i, 93, 1), prop(a, homo, to_the_image_of_god)).
conclusio(st(i, 93, 1), prop(e, homo, a_perfect_image_of_god)).

ratio(st(i, 93, 1), obj(1),
      [ homo_est_creatura_dei - prop(a, homo, creature),
        quam_imaginem_ponetis_ei - prop(e, creature, to_the_image_of_god) ],
      prop(e, homo, to_the_image_of_god)).
ratio(st(i, 93, 1), obj(2),
      [ esse_dei_imaginem_est_proprium_primogeniti - prop(a, to_the_image_of_god, the_first_born_of_every_creature),
        homo_non_est_primogenitus_omnis_creaturae - prop(e, homo, the_first_born_of_every_creature) ],
      prop(e, homo, to_the_image_of_god)).
ratio(st(i, 93, 1), obj(3),
      [ imago_est_species_indifferens_et_coaequata - prop(a, to_the_image_of_god, of_the_same_species_as_god_and_equal_to_him),
        non_est_species_indifferens_dei_et_hominis - prop(e, homo, of_the_same_species_as_god_and_equal_to_him) ],
      prop(e, homo, to_the_image_of_god)).
ratio(st(i, 93, 1), sed_contra,
      [ faciamus_hominem_ad_imaginem_nostram - prop(a, homo, to_the_image_of_god) ],
      prop(a, homo, to_the_image_of_god)).
%   Likeness belongs to the notion of image, and image adds that it is
%   copied from another; in man there is a likeness of God copied from
%   Him as from an exemplar.
ratio(st(i, 93, 1), respondeo(1),
      [ in_homine_invenitur_aliqua_dei_similitudo_ab_exemplari - prop(a, homo, having_a_likeness_of_god_copied_from_him_as_from_an_exemplar),
        imago_addit_supra_similitudinem_quod_sit_ex_alio_expressum - prop(a, having_a_likeness_of_god_copied_from_him_as_from_an_exemplar, to_the_image_of_god) ],
      prop(a, homo, to_the_image_of_god)).
%   Equality is not of the notion of image, but of a perfect image; and
%   the likeness in man is not one of equality, the exemplar infinitely
%   excelling its copy.  So the image is imperfect, and man is made
%   "to" the image, the preposition signifying approach from a distance.
ratio(st(i, 93, 1), respondeo(2),
      [ non_est_similitudo_secundum_aequalitatem - prop(a, homo, having_a_likeness_to_god_not_of_equality),
        aequalitas_est_de_ratione_perfectae_imaginis - prop(e, having_a_likeness_to_god_not_of_equality, a_perfect_image_of_god) ],
      prop(e, homo, a_perfect_image_of_god)).
%   Ad 1: the prophet speaks of bodily images made by man; but God
%   Himself made in man a spiritual image of Himself.
ratio(st(i, 93, 1), ad(1),
      [ deus_sibi_in_homine_posuit_spiritualem_imaginem - prop(a, homo, bearing_a_spiritual_image_god_made_of_himself) ],
      prop(a, homo, bearing_a_spiritual_image_god_made_of_himself)).
%   Ad 2: the First-Born is the perfect image, in an identical nature,
%   as the king's image in his son, and is called "image", never "to
%   the image"; man is "to the image", as in an alien nature, as the
%   king's image in a silver coin.
ratio(st(i, 93, 1), ad(2),
      [ imago_dei_in_homine_sicut_in_aliena_natura - prop(e, homo, the_first_born_of_every_creature),
        homo_propter_imperfectionem_dicitur_ad_imaginem - prop(a, homo, to_the_image_of_god) ],
      prop(o, to_the_image_of_god, the_first_born_of_every_creature)).
%   Ad 3: one is said not only by number, species or genus, but also by
%   analogy or proportion, and so there is a unity of the creature with
%   God; "adequately representing" belongs to a perfect image.

solutio(st(i, 93, 1), 1, distinguo(quam_imaginem_ponetis_ei, sensus(de_imaginibus_corporalibus_ab_homine_fabricatis), sensus(de_imagine_spirituali_quam_deus_ipse_posuit))).
solutio(st(i, 93, 1), 2, nego(esse_dei_imaginem_est_proprium_primogeniti)).
solutio(st(i, 93, 1), 3, distinguo(imago_est_species_indifferens_et_coaequata, sensus(de_imagine_perfecta), sensus(de_imagine_imperfecta_secundum_analogiam))).

st_cite(homo_est_creatura_dei, '(implicitum:) homo est creatura Dei', '(implicit:) man is a creature of God').
st_cite(quam_imaginem_ponetis_ei, 'dicitur enim Isaiae XL, cui similem fecistis Deum; aut quam imaginem ponetis ei', 'for it is written (Is. 40:18): "To whom have you likened God? or what image will you make for Him?"').
st_cite(esse_dei_imaginem_est_proprium_primogeniti, 'esse Dei imaginem est proprium primogeniti, de quo dicit apostolus, ad Colos. I, qui est imago Dei invisibilis, primogenitus omnis creaturae', 'to be the image of God is the property of the First-Begotten, of Whom the Apostle says (Col. 1:15): "Who is the image of the invisible God, the First-Born of every creature."').
st_cite(homo_non_est_primogenitus_omnis_creaturae, '(implicitum:) homo non est primogenitus omnis creaturae', '(implicit:) man is not the First-Born of every creature').
st_cite(imago_est_species_indifferens_et_coaequata, 'Hilarius dicit, in libro de Synod., quod imago est eius rei ad quam imaginatur, species indifferens; et iterum dicit quod imago est rei ad rem coaequandam indiscreta et unita similitudo', 'Hilary says ... that "an image is of the same species as that which it represents"; and he also says that "an image is the undivided and united likeness of one thing adequately representing another."').
st_cite(non_est_species_indifferens_dei_et_hominis, 'sed non est species indifferens Dei et hominis; nec potest esse aequalitas hominis ad Deum', 'but there is no species common to both God and man; nor can there be a comparison of equality between God and man').
st_cite(faciamus_hominem_ad_imaginem_nostram, 'faciamus hominem ad imaginem et similitudinem nostram', 'Let Us make man to Our own image and likeness').
st_cite(in_homine_invenitur_aliqua_dei_similitudo_ab_exemplari, 'manifestum est autem quod in homine invenitur aliqua Dei similitudo, quae deducitur a Deo sicut ab exemplari', 'now it is manifest that in man there is some likeness to God, copied from God as from an exemplar').
st_cite(imago_addit_supra_similitudinem_quod_sit_ex_alio_expressum, 'ex quo patet quod similitudo est de ratione imaginis, et quod imago aliquid addit supra rationem similitudinis, scilicet quod sit ex alio expressum', 'hence it is clear that likeness is essential to an image; and that an image adds something to likeness ... namely, that it is copied from something else').
st_cite(non_est_similitudo_secundum_aequalitatem, 'non tamen est similitudo secundum aequalitatem, quia in infinitum excedit exemplar hoc tale exemplatum', 'yet this likeness is not one of equality, for such an exemplar infinitely excels its copy').
st_cite(aequalitas_est_de_ratione_perfectae_imaginis, 'est tamen de ratione perfectae imaginis, nam in perfecta imagine non deest aliquid imagini, quod insit illi de quo expressa est', 'yet this is of the essence of a perfect image; for in a perfect image nothing is wanting that is to be found in that of which it is a copy').
st_cite(deus_sibi_in_homine_posuit_spiritualem_imaginem, 'sed Deus ipse sibi in homine posuit spiritualem imaginem', 'but God made a spiritual image to Himself in man').
st_cite(imago_dei_in_homine_sicut_in_aliena_natura, 'imago Dei est in filio suo primogenito sicut imago regis in filio sibi connaturali; in homine autem sicut in aliena natura, sicut imago regis in nummo argenteo', 'the Image of God exists in His first-born Son; as the image of the king is in his son, who is of the same nature as himself: whereas it exists in man as in an alien nature, as the image of the king is in a silver coin').
st_cite(homo_propter_imperfectionem_dicitur_ad_imaginem, 'homo vero et propter similitudinem dicitur imago; et propter imperfectionem similitudinis, dicitur ad imaginem', 'but man is said to be both "image" by reason of the likeness; and "to the image" by reason of the imperfect likeness').

%   ================================================================
%   a.2  Utrum imago Dei inveniatur in irrationalibus creaturis.

conclusio(st(i, 93, 2), prop(e, irrational_creature, to_the_image_of_god)).

ratio(st(i, 93, 2), obj(1),
      [ deus_est_causa_etiam_irrationalium - prop(a, irrational_creature, an_effect_of_god),
        causata_habent_causarum_contingentes_imagines - prop(a, an_effect_of_god, to_the_image_of_god) ],
      prop(a, irrational_creature, to_the_image_of_god)).
ratio(st(i, 93, 2), obj(2),
      [ radius_solaris_maxime_habet_similitudinem_divinae_bonitatis - prop(a, radius_solaris, having_a_very_great_likeness_to_the_divine_goodness),
        quanto_expressior_similitudo_tanto_magis_accedit_ad_imaginem - prop(a, having_a_very_great_likeness_to_the_divine_goodness, to_the_image_of_god) ],
      prop(a, radius_solaris, to_the_image_of_god)).
ratio(st(i, 93, 2), obj(3),
      [ universum_est_perfectius_in_bonitate_quam_homo - prop(a, universum, more_perfect_in_goodness_than_man),
        quanto_perfectius_in_bonitate_tanto_magis_deo_simile - prop(a, more_perfect_in_goodness_than_man, to_the_image_of_god_as_a_whole) ],
      prop(a, universum, to_the_image_of_god_as_a_whole)).
ratio(st(i, 93, 2), obj(4),
      [ mundum_mente_gerens_similique_in_imagine_formans - prop(a, universum, formed_by_god_into_his_image),
        totus_mundus_est_ad_imaginem_dei - prop(a, formed_by_god_into_his_image, to_the_image_of_god_as_a_whole) ],
      prop(a, universum, to_the_image_of_god_as_a_whole)).
ratio(st(i, 93, 2), sed_contra,
      [ ea_quae_non_habent_intellectum_non_sunt_ad_imaginem - prop(e, irrational_creature, to_the_image_of_god) ],
      prop(e, irrational_creature, to_the_image_of_god)).
%   Not every likeness makes an image, not a generic one nor one of a
%   common accident: an image needs likeness in species, which follows
%   the ultimate difference.  Things are like God by being, by living,
%   and by understanding; so only intellectual creatures are, properly,
%   to the image of God.
ratio(st(i, 93, 2), respondeo,
      [ requiritur_ad_rationem_imaginis_similitudo_secundum_speciem - prop(a, to_the_image_of_god, like_to_god_as_understanding),
        creaturae_irrationales_non_intelligunt - prop(e, irrational_creature, like_to_god_as_understanding) ],
      prop(e, irrational_creature, to_the_image_of_god)).
%   Ad 1: the imperfect participates the perfect; so what falls short of
%   an image, having some likeness of God, participates something of it:
%   "contingent images", as far as they happen to be so, not simply.
ratio(st(i, 93, 2), ad(1),
      [ ea_quae_deficiunt_a_ratione_imaginis_participant_aliquid - prop(a, irrational_creature, participating_something_of_the_nature_of_an_image) ],
      prop(a, irrational_creature, participating_something_of_the_nature_of_an_image)).
%   Ad 2: Dionysius compares the solar ray to the divine goodness as to
%   causality, not as to the dignity of nature an image requires.
ratio(st(i, 93, 2), ad(2),
      [ non_secundum_dignitatem_naturae_quae_requiritur_ad_imaginem - prop(a, to_the_image_of_god, like_to_god_in_dignity_of_nature),
        dionysius_assimilat_radium_quantum_ad_causalitatem - prop(e, radius_solaris, like_to_god_in_dignity_of_nature) ],
      prop(e, radius_solaris, to_the_image_of_god)).
%   Ad 3: the universe is more perfect in goodness extensively and
%   diffusively, the intellectual creature intensively and collectively;
%   or else, a part is divided not against the whole but against another
%   part: the universe is to the image by a part of it, not as a whole.
ratio(st(i, 93, 2), ad(3),
      [ universum_secundum_aliquam_sui_partem_est_ad_imaginem - prop(e, universum, to_the_image_of_god_as_a_whole) ],
      prop(e, universum, to_the_image_of_god_as_a_whole)).
%   Ad 4: Boethius takes image for the likeness of an artifact to the
%   art in the artist's mind; so every creature is an image of its type
%   in the divine mind; here we speak of likeness in nature.

solutio(st(i, 93, 2), 1, distinguo(causata_habent_causarum_contingentes_imagines, sensus(quantum_contingit_ea_habere), sensus(simpliciter))).
solutio(st(i, 93, 2), 2, distinguo(radius_solaris_maxime_habet_similitudinem_divinae_bonitatis, sensus(quantum_ad_causalitatem), sensus(secundum_dignitatem_naturae))).
solutio(st(i, 93, 2), 3, distinguo(universum_est_perfectius_in_bonitate_quam_homo, sensus(extensive_et_diffusive), sensus(intensive_et_collective))).
solutio(st(i, 93, 2), 4, distinguo(totus_mundus_est_ad_imaginem_dei, sensus(secundum_similitudinem_artificiati_ad_artem), sensus(secundum_similitudinem_in_natura))).

st_cite(deus_est_causa_etiam_irrationalium, 'sed Deus est causa non solum rationalium creaturarum, sed etiam irrationalium', 'but God is the cause not only of rational, but also of irrational creatures').
st_cite(causata_habent_causarum_contingentes_imagines, 'dicit enim Dionysius, in libro de Div. Nom., habent causata causarum suarum contingentes imagines', 'for Dionysius says (Div. Nom. ii): "Effects are contingent images of their causes."').
st_cite(radius_solaris_maxime_habet_similitudinem_divinae_bonitatis, 'sed Dionysius dicit, IV cap. de Div. Nom., quod radius solaris maxime habet similitudinem divinae bonitatis', 'but Dionysius says (Div. Nom. iv) that "the solar ray has a very great similitude to the Divine goodness."').
st_cite(quanto_expressior_similitudo_tanto_magis_accedit_ad_imaginem, 'quanto est expressior similitudo in aliquo, tanto magis accedit ad rationem imaginis', 'the more distinct a likeness is, the nearer it approaches to the nature of an image').
st_cite(universum_est_perfectius_in_bonitate_quam_homo, 'sed totum universum est perfectius in bonitate quam homo', 'but the whole universe is more perfect in goodness than man').
st_cite(quanto_perfectius_in_bonitate_tanto_magis_deo_simile, 'quanto aliquid est magis perfectum in bonitate, tanto magis est Deo simile', 'the more perfect anything is in goodness, the more it is like God').
st_cite(mundum_mente_gerens_similique_in_imagine_formans, 'Boetius in libro de Consol., dicit de Deo, mundum mente gerens, similique in imagine formans', 'Boethius (De Consol. iii) says of God: "Holding the world in His mind, and forming it into His image."').
st_cite(totus_mundus_est_ad_imaginem_dei, 'ergo totus mundus est ad imaginem Dei, et non solum rationalis creatura', 'therefore the whole world is to the image of God, and not only the rational creature').
st_cite(ea_quae_non_habent_intellectum_non_sunt_ad_imaginem, 'hoc excellit in homine, quia Deus ad imaginem suam hominem fecit, propter hoc quod dedit ei mentem intellectualem, qua praestat pecoribus. Ea ergo quae non habent intellectum, non sunt ad imaginem Dei', 'Man''s excellence consists in the fact that God made him to His own image by giving him an intellectual soul, which raises him above the beasts of the field." Therefore things without intellect are not made to God''s image').
st_cite(requiritur_ad_rationem_imaginis_similitudo_secundum_speciem, 'requiritur autem ad rationem imaginis quod sit similitudo secundum speciem ... Manifestum est autem quod similitudo speciei attenditur secundum ultimam differentiam. Assimilantur autem aliqua Deo, primo quidem, et maxime communiter, inquantum sunt; secundo vero, inquantum vivunt; tertio vero, inquantum sapiunt vel intelligunt', 'but the nature of an image requires likeness in species ... Now it is manifest that specific likeness follows the ultimate difference. But some things are like to God first and most commonly because they exist; secondly, because they live; and thirdly because they know or understand').
st_cite(creaturae_irrationales_non_intelligunt, '(implicitum:) creaturae irrationales non intelligunt', '(implicit:) irrational creatures do not understand').
st_cite(ea_quae_deficiunt_a_ratione_imaginis_participant_aliquid, 'omne imperfectum est quaedam participatio perfecti. Et ideo etiam ea quae deficiunt a ratione imaginis, inquantum tamen aliqualem Dei similitudinem habent, participant aliquid de ratione imaginis', 'everything imperfect is a participation of what is perfect. Therefore even what falls short of the nature of an image, so far as it possesses any sort of likeness to God, participates in some degree the nature of an image').
st_cite(non_secundum_dignitatem_naturae_quae_requiritur_ad_imaginem, 'non secundum dignitatem naturae, quae requiritur ad rationem imaginis', 'not as regards its natural dignity which is involved in the idea of an image').
st_cite(dionysius_assimilat_radium_quantum_ad_causalitatem, 'Dionysius assimilat radium solarem divinae bonitati quantum ad causalitatem', 'Dionysius compares the solar ray to Divine goodness, as regards its causality').
st_cite(universum_secundum_aliquam_sui_partem_est_ad_imaginem, 'cum dicitur quod sola natura intellectualis est ad imaginem Dei, non excluditur quin universum, secundum aliquam sui partem, sit ad imaginem Dei; sed excluduntur aliae partes universi', 'when we say that the intellectual nature alone is to the image of God, we do not mean that the universe in any part is not to God''s image, but that the other parts are excluded').

%   ================================================================
%   a.3  Utrum Angelus sit magis ad imaginem Dei quam homo.

conclusio(st(i, 93, 3), prop(a, angel, more_to_the_image_of_god_than_man)).
conclusio(st(i, 93, 3), prop(a, homo, more_like_god_than_the_angels_in_some_respects)).

ratio(st(i, 93, 3), obj(1),
      [ deus_nulli_alii_creaturae_dedit_quod_sit_ad_imaginem_nisi_homini - prop(e, a_creature_other_than_man, more_to_the_image_of_god_than_man),
        angelus_est_creatura_alia_ab_homine - prop(a, angel, a_creature_other_than_man) ],
      prop(e, angel, more_to_the_image_of_god_than_man)).
ratio(st(i, 93, 3), obj(2),
      [ homo_nulla_interposita_creatura_formatur_a_deo - prop(e, angel, more_akin_to_god_than_man),
        imago_dei_dicitur_creatura_inquantum_deo_coniungitur - prop(a, more_to_the_image_of_god_than_man, more_akin_to_god_than_man) ],
      prop(e, angel, more_to_the_image_of_god_than_man)).
ratio(st(i, 93, 3), obj(3),
      [ creatura_dicitur_ad_imaginem_inquantum_est_intellectualis_naturae - prop(a, angel, a_creature_of_an_intellectual_nature),
        intellectualis_natura_non_intenditur_nec_remittitur - prop(e, a_creature_of_an_intellectual_nature, more_to_the_image_of_god_than_man) ],
      prop(e, angel, more_to_the_image_of_god_than_man)).
ratio(st(i, 93, 3), sed_contra,
      [ angelus_dicitur_signaculum_similitudinis - prop(a, angel, more_to_the_image_of_god_than_man) ],
      prop(a, angel, more_to_the_image_of_god_than_man)).
%   As to that in which the notion of image is first found, the
%   intellectual nature, the image is more in the angels, whose
%   intellectual nature is more perfect; so, simply, the angel is more
%   to the image of God.
ratio(st(i, 93, 3), respondeo(1),
      [ intellectualis_natura_perfectior_est_in_angelis - prop(a, angel, more_perfect_in_intellectual_nature_than_man),
        quantum_ad_intellectualem_naturam_imago_magis_in_angelis - prop(a, more_perfect_in_intellectual_nature_than_man, more_to_the_image_of_god_than_man) ],
      prop(a, angel, more_to_the_image_of_god_than_man)).
%   As to what is secondary, man imitates God more: man is from man as
%   God from God, and the soul is whole in the whole body and whole in
%   each part, as God to the world; so man is more like God in some
%   respects.
ratio(st(i, 93, 3), respondeo(2),
      [ homo_est_de_homine_sicut_deus_de_deo - prop(a, homo, imitating_god_in_proceeding_from_man_and_having_a_soul_whole_in_every_part),
        secundum_haec_magis_invenitur_imago_in_homine - prop(a, imitating_god_in_proceeding_from_man_and_having_a_soul_whole_in_every_part, more_like_god_than_the_angels_in_some_respects) ],
      prop(a, homo, more_like_god_than_the_angels_in_some_respects)).
%   Ad 1: Augustine excludes from the image the lower creatures lacking
%   intellect, not the angels.
%   Ad 2: as fire is the subtlest of bodies by its species, though one
%   fire is subtler than another, so nothing is more akin to God than
%   the human mind in the genus of intellectual nature.
%   Ad 3: that substance admits no more and less means that one
%   individual does not share its species more at one time than at
%   another, not that one species is not more perfect than another.

solutio(st(i, 93, 3), 1, distinguo(deus_nulli_alii_creaturae_dedit_quod_sit_ad_imaginem_nisi_homini, sensus(de_inferioribus_creaturis_intellectu_carentibus), sensus(de_angelis))).
solutio(st(i, 93, 3), 2, distinguo(homo_nulla_interposita_creatura_formatur_a_deo, sensus(secundum_genus_intellectualis_naturae), sensus(secundum_speciem_naturae_intellectualis))).
solutio(st(i, 93, 3), 3, distinguo(intellectualis_natura_non_intenditur_nec_remittitur, sensus(quod_unum_individuum_non_participat_speciem_magis_et_minus), sensus(quod_una_species_substantiae_non_sit_perfectior_alia))).

st_cite(deus_nulli_alii_creaturae_dedit_quod_sit_ad_imaginem_nisi_homini, 'Deus nulli alii creaturae dedit quod sit ad imaginem suam, nisi homini', 'God granted to no other creature besides man to be to His image').
st_cite(angelus_est_creatura_alia_ab_homine, '(implicitum:) Angelus est creatura alia ab homine', '(implicit:) the angel is a creature other than man').
st_cite(homo_nulla_interposita_creatura_formatur_a_deo, 'homo ita est ad imaginem Dei, ut, nulla interposita creatura, formetur a Deo. Et ideo nihil est illi coniunctius', 'man is so much to God''s image that God did not make any creature to be between Him and man: and therefore nothing is more akin to Him').
st_cite(imago_dei_dicitur_creatura_inquantum_deo_coniungitur, 'sed imago Dei dicitur aliqua creatura, inquantum Deo coniungitur', 'but a creature is called God''s image so far as it is akin to God').
st_cite(creatura_dicitur_ad_imaginem_inquantum_est_intellectualis_naturae, 'creatura dicitur ad imaginem Dei, inquantum est intellectualis naturae', 'a creature is said to be to God''s image so far as it is of an intellectual nature').
st_cite(intellectualis_natura_non_intenditur_nec_remittitur, 'sed intellectualis natura non intenditur nec remittitur, non enim est de genere accidentis, cum sit in genere substantiae', 'but the intellectual nature does not admit of intensity or remissness; for it is not an accidental thing, since it is a substance').
st_cite(angelus_dicitur_signaculum_similitudinis, 'Angelus dicitur signaculum similitudinis, quia in eo similitudo divinae imaginis magis insinuatur expressa', 'the angel is called a "seal of resemblance" ... because in him the resemblance of the Divine image is wrought with greater expression').
st_cite(intellectualis_natura_perfectior_est_in_angelis, 'quia intellectualis natura perfectior est in eis', 'because their intellectual nature is more perfect').
st_cite(quantum_ad_intellectualem_naturam_imago_magis_in_angelis, 'uno modo, quantum ad id in quo primo consideratur ratio imaginis, quod est intellectualis natura. Et sic imago Dei est magis in Angelis quam sit in hominibus', 'first, we may consider in it that in which the image chiefly consists, that is, the intellectual nature. Thus the image of God is more perfect in the angels than in man').
st_cite(homo_est_de_homine_sicut_deus_de_deo, 'prout scilicet in homine invenitur quaedam Dei imitatio, inquantum scilicet homo est de homine, sicut Deus de Deo; et inquantum anima hominis est tota in toto corpore eius, et iterum tota in qualibet parte ipsius, sicut Deus se habet ad mundum', 'so far as to observe in man a certain imitation of God, consisting in the fact that man proceeds from man, as God from God').
st_cite(secundum_haec_magis_invenitur_imago_in_homine, 'et secundum haec et similia, magis invenitur Dei imago in homine quam in Angelo', 'in these and the like things the image of God is more perfect in man than it is in the angels').

%   ================================================================
%   a.4  Utrum imago Dei inveniatur in quolibet homine.

conclusio(st(i, 93, 4), prop(a, man, having_the_image_of_god)).

ratio(st(i, 93, 4), obj(1),
      [ mulier_est_individuum_humanae_speciei - prop(a, mulier, man),
        vir_est_imago_dei_mulier_autem_imago_viri - prop(e, mulier, having_the_image_of_god) ],
      prop(o, man, having_the_image_of_god)).
ratio(st(i, 93, 4), obj(2),
      [ quos_praescivit_conformes_fieri_imagini_filii_praedestinavit - prop(a, having_the_image_of_god, predestined),
        non_omnes_homines_praedestinati_sunt - prop(e, homo_non_praedestinatus, predestined),
        homo_non_praedestinatus_est_homo - prop(a, homo_non_praedestinatus, man) ],
      prop(o, man, having_the_image_of_god)).
ratio(st(i, 93, 4), obj(3),
      [ per_peccatum_fit_homo_deo_dissimilis - prop(a, peccator, unlike_god),
        similitudo_est_de_ratione_imaginis - prop(e, unlike_god, having_the_image_of_god),
        peccator_est_homo - prop(a, peccator, man) ],
      prop(o, man, having_the_image_of_god)).
ratio(st(i, 93, 4), sed_contra,
      [ in_imagine_pertransit_homo - prop(a, man, having_the_image_of_god) ],
      prop(a, man, having_the_image_of_god)).
%   The intellectual nature imitates God chiefly in that God understands
%   and loves Himself; so the image is threefold: the natural aptitude
%   to understand and love God, in the nature of the mind, common to all
%   men; the conformity of grace, in the just; the likeness of glory, in
%   the blessed.  The first is in every man.
ratio(st(i, 93, 4), respondeo,
      [ homo_habet_aptitudinem_naturalem_ad_intelligendum_et_amandum_deum - prop(a, man, having_a_natural_aptitude_for_understanding_and_loving_god),
        prima_imago_invenitur_in_omnibus_hominibus - prop(a, having_a_natural_aptitude_for_understanding_and_loving_god, having_the_image_of_god) ],
      prop(a, man, having_the_image_of_god)).
%   Ad 1: the image, as to the intellectual nature in which it chiefly
%   consists, is in both man and woman; secondarily it is in man and not
%   in woman, man being the beginning and end of woman, as God of every
%   creature.
ratio(st(i, 93, 4), ad(1),
      [ tam_in_viro_quam_in_muliere_invenitur_dei_imago - prop(a, mulier, having_the_image_of_god) ],
      prop(a, mulier, having_the_image_of_god)).
%   Ad 2 and 3: these reasons speak of the image by conformity of grace
%   and of glory.
ratio(st(i, 93, 4), ad(2),
      [ rationes_procedunt_de_imagine_gratiae_et_gloriae - prop(a, man, having_the_image_of_creation_though_not_always_of_grace_or_glory) ],
      prop(a, man, having_the_image_of_creation_though_not_always_of_grace_or_glory)).

solutio(st(i, 93, 4), 1, distinguo(vir_est_imago_dei_mulier_autem_imago_viri, sensus(quantum_ad_id_quod_secundario_invenitur_in_viro), sensus(quantum_ad_intellectualem_naturam))).
solutio(st(i, 93, 4), 2, distinguo(quos_praescivit_conformes_fieri_imagini_filii_praedestinavit, sensus(de_imagine_secundum_conformitatem_gratiae_et_gloriae), sensus(de_imagine_creationis))).
solutio(st(i, 93, 4), 3, distinguo(similitudo_est_de_ratione_imaginis, sensus(de_imagine_secundum_conformitatem_gratiae_et_gloriae), sensus(de_imagine_creationis))).

st_cite(mulier_est_individuum_humanae_speciei, 'cum ergo mulier sit individuum humanae speciei', 'as woman is an individual of the human species').
st_cite(vir_est_imago_dei_mulier_autem_imago_viri, 'dicit enim apostolus, I ad Cor. XI, quod vir est imago Dei, mulier autem est imago viri', 'for the Apostle says that "man is the image of God, but woman is the image ... of man"').
st_cite(quos_praescivit_conformes_fieri_imagini_filii_praedestinavit, 'illos quos Deus praescivit conformes fieri imagini filii sui, hos praedestinavit', 'Whom God foreknew, He also predestined to be made conformable to the image of His Son').
st_cite(non_omnes_homines_praedestinati_sunt, 'sed non omnes homines praedestinati sunt', 'but all men are not predestined').
st_cite(homo_non_praedestinatus_est_homo, '(implicitum:) homo non praedestinatus est homo', '(implicit:) a man not predestined is a man').
st_cite(per_peccatum_fit_homo_deo_dissimilis, 'sed per peccatum fit homo Deo dissimilis', 'but by sin man becomes unlike God').
st_cite(similitudo_est_de_ratione_imaginis, 'similitudo est de ratione imaginis, ut supra dictum est', 'likeness belongs to the nature of the image, as above explained').
st_cite(peccator_est_homo, '(implicitum:) peccator est homo', '(implicit:) the sinner is a man').
st_cite(in_imagine_pertransit_homo, 'veruntamen in imagine pertransit homo', 'Surely man passeth as an image').
st_cite(homo_habet_aptitudinem_naturalem_ad_intelligendum_et_amandum_deum, 'secundum quod homo habet aptitudinem naturalem ad intelligendum et amandum Deum, et haec aptitudo consistit in ipsa natura mentis, quae est communis omnibus hominibus', 'inasmuch as man possesses a natural aptitude for understanding and loving God; and this aptitude consists in the very nature of the mind, which is common to all men').
st_cite(prima_imago_invenitur_in_omnibus_hominibus, 'prima ergo imago invenitur in omnibus hominibus', 'the first is found in all men').
st_cite(tam_in_viro_quam_in_muliere_invenitur_dei_imago, 'tam in viro quam in muliere invenitur Dei imago quantum ad id in quo principaliter ratio imaginis consistit, scilicet quantum ad intellectualem naturam', 'the image of God, in its principal signification, namely the intellectual nature, is found both in man and in woman').
st_cite(rationes_procedunt_de_imagine_gratiae_et_gloriae, 'illae rationes procedunt de imagine quae est secundum conformitatem gratiae et gloriae', 'these reasons refer to the image consisting in the conformity of grace and glory').

%   ================================================================
%   a.5  Utrum in homine sit imago Dei quantum ad Trinitatem
%        personarum.

conclusio(st(i, 93, 5), prop(a, homo, to_the_image_of_god_as_to_the_trinity_of_persons)).

ratio(st(i, 93, 5), obj(1),
      [ una_est_trinitatis_divinitas_et_imago_ad_quam_factus_est_homo - prop(a, homo, to_the_image_of_god_by_imitation_of_the_divine_nature),
        imago_est_quantum_ad_essentiam_non_quantum_ad_trinitatem - prop(e, to_the_image_of_god_by_imitation_of_the_divine_nature, to_the_image_of_god_as_to_the_trinity_of_persons) ],
      prop(e, homo, to_the_image_of_god_as_to_the_trinity_of_persons)).
ratio(st(i, 93, 5), obj(2),
      [ imago_attenditur_secundum_aeternitatem_et_liberum_arbitrium - prop(a, homo, to_the_image_of_god_by_imitation_of_the_divine_nature),
        haec_omnia_pertinent_ad_essentiae_unitatem - prop(e, to_the_image_of_god_by_imitation_of_the_divine_nature, to_the_image_of_god_as_to_the_trinity_of_persons) ],
      prop(e, homo, to_the_image_of_god_as_to_the_trinity_of_persons)).
ratio(st(i, 93, 5), obj(3),
      [ imago_ducit_in_cognitionem_eius_cuius_est_imago - if(prop(a, homo, to_the_image_of_god_as_to_the_trinity_of_persons), prop(a, homo, able_to_know_the_trinity_by_natural_reason)),
        trinitas_non_cognoscitur_naturali_ratione - prop(e, homo, able_to_know_the_trinity_by_natural_reason) ],
      prop(e, homo, to_the_image_of_god_as_to_the_trinity_of_persons)).
ratio(st(i, 93, 5), obj(4),
      [ esset_in_homine_imago_filii_tantum - prop(a, homo, to_the_image_of_the_son_only),
        solus_filius_est_imago_patris - prop(e, to_the_image_of_the_son_only, to_the_image_of_god_as_to_the_trinity_of_persons) ],
      prop(e, homo, to_the_image_of_god_as_to_the_trinity_of_persons)).
ratio(st(i, 93, 5), sed_contra,
      [ homo_ad_imaginem_factus_ostendit_pluralitatem_personarum - prop(a, homo, to_the_image_of_god_as_to_the_trinity_of_persons) ],
      prop(a, homo, to_the_image_of_god_as_to_the_trinity_of_persons)).
%   The distinction of the divine Persons is by origin, and the mode of
%   origin suits each thing's nature; so to be to the image by imitating
%   the divine nature does not exclude being to it by representing the
%   three Persons: the one follows from the other.
ratio(st(i, 93, 5), respondeo,
      [ homo_est_ad_imaginem_dei_quantum_ad_naturam_divinam - prop(a, homo, to_the_image_of_god_by_imitation_of_the_divine_nature),
        unum_ad_alterum_sequitur - prop(a, to_the_image_of_god_by_imitation_of_the_divine_nature, to_the_image_of_god_as_to_the_trinity_of_persons) ],
      prop(a, homo, to_the_image_of_god_as_to_the_trinity_of_persons)).
%   Ad 1 and 2 are clear from this.
%   Ad 3: the argument would hold if the image in man represented God
%   perfectly; but the difference between the trinity in us and the
%   divine Trinity is very great.
ratio(st(i, 93, 5), ad(3),
      [ maxima_est_differentia_huius_trinitatis_ad_trinitatem_divinam - prop(e, homo, an_image_representing_god_perfectly) ],
      prop(e, homo, an_image_representing_god_perfectly)).
%   Ad 4: Augustine rejects the opinion that man is the image of the Son
%   only: the Son being like the Father in essence, man made like the
%   Son is made like the Father; and the Father would have said "to Thy
%   image", not "Our".  The Trinity made man to Its image.
ratio(st(i, 93, 5), ad(4),
      [ deus_trinitas_fecit_hominem_ad_imaginem_suam - prop(e, homo, to_the_image_of_the_son_only) ],
      prop(e, homo, to_the_image_of_the_son_only)).

solutio(st(i, 93, 5), 1, nego(imago_est_quantum_ad_essentiam_non_quantum_ad_trinitatem)).
solutio(st(i, 93, 5), 2, nego(haec_omnia_pertinent_ad_essentiae_unitatem)).
solutio(st(i, 93, 5), 3, nego(imago_ducit_in_cognitionem_eius_cuius_est_imago)).
solutio(st(i, 93, 5), 4, nego(esset_in_homine_imago_filii_tantum)).

st_cite(una_est_trinitatis_divinitas_et_imago_ad_quam_factus_est_homo, 'una est sanctae Trinitatis essentialiter divinitas, et imago ad quam factus est homo. Et Hilarius, in V de Trin., dicit quod homo fit ad communem Trinitatis imaginem', 'One in essence is the Godhead of the Holy Trinity; and one is the image to which man was made." And Hilary (De Trin. v) says: "Man is made to the image of that which is common in the Trinity."').
st_cite(imago_est_quantum_ad_essentiam_non_quantum_ad_trinitatem, 'est ergo in homine imago Dei quantum ad essentiam, et non quantum ad Trinitatem personarum', 'therefore the image of God in man is of the Divine Essence, and not of the Trinity of Persons').
st_cite(imago_attenditur_secundum_aeternitatem_et_liberum_arbitrium, 'imago Dei attenditur in homine secundum aeternitatem. Damascenus etiam dicit quod hominem esse ad imaginem Dei, significat intellectuale, et arbitrio liberum, et per se potestativum', 'the image of God in man is to be referred to eternity. Damascene also says (De Fide Orth. ii, 12) that the image of God in man belongs to him as "an intelligent being endowed with free-will and self-movement."').
st_cite(haec_omnia_pertinent_ad_essentiae_unitatem, 'haec autem omnia non pertinent ad distinctionem personarum, sed magis ad essentiae unitatem', 'now all these things belong more to the unity of the Essence than to the distinction of the Persons').
st_cite(imago_ducit_in_cognitionem_eius_cuius_est_imago, 'imago ducit in cognitionem eius cuius est imago. Si igitur in homine est imago Dei secundum Trinitatem personarum, cum homo per naturalem rationem seipsum cognoscere possit, sequeretur quod per naturalem cognitionem posset homo cognoscere Trinitatem divinarum personarum', 'an image leads to the knowledge of that of which it is the image. Therefore, if there is in man the image of God as to the Trinity of Persons; since man can know himself by his natural reason, it follows that by his natural knowledge man could know the Trinity of the Divine Persons').
st_cite(trinitas_non_cognoscitur_naturali_ratione, 'quod est falsum, ut supra ostensum est', 'which is untrue, as was shown above').
st_cite(esset_in_homine_imago_filii_tantum, '(implicitum:) si in homine attenderetur Dei imago secundum personam, esset in homine imago filii tantum', '(implicit:) if in man there were an image of God as regards the Person, it would be an image of the Son only').
st_cite(solus_filius_est_imago_patris, 'nomen imaginis non cuilibet trium personarum convenit, sed soli filio, dicit enim Augustinus, in VI de Trin., quod solus filius est imago patris', 'the name of Image is not applicable to any of the Three Persons, but only to the Son; for Augustine says (De Trin. vi, 2) that "the Son alone is the image of the Father."').
st_cite(homo_ad_imaginem_factus_ostendit_pluralitatem_personarum, 'Hilarius, in IV de Trin., per hoc quod homo dicitur ad imaginem Dei factus, ostendit pluralitatem divinarum personarum', 'Hilary says (De Trin. iv): "The plurality of the Divine Persons is proved from the fact that man is said to have been made to the image of God."').
st_cite(homo_est_ad_imaginem_dei_quantum_ad_naturam_divinam, 'sic igitur dicendum est in homine esse imaginem Dei et quantum ad naturam divinam, et quantum ad Trinitatem personarum', 'we must, therefore, say that in man there exists the image of God, both as regards the Divine Nature and as regards the Trinity of Persons').
st_cite(unum_ad_alterum_sequitur, 'unde esse ad imaginem Dei secundum imitationem divinae naturae, non excludit hoc quod est esse ad imaginem Dei secundum repraesentationem trium personarum; sed magis unum ad alterum sequitur', 'and therefore to be to the image of God by imitation of the Divine Nature does not exclude being to the same image by the representation of the Divine Persons: but rather one follows from the other').
st_cite(maxima_est_differentia_huius_trinitatis_ad_trinitatem_divinam, 'ratio illa procederet, si imago Dei esset in homine perfecte repraesentans Deum. Sed, sicut Augustinus dicit in XV de Trin., maxima est differentia huius Trinitatis quae est in nobis, ad Trinitatem divinam', 'this argument would avail if the image of God in man represented God in a perfect manner. But, as Augustine says (De Trin. xv, 6), there is a great difference between the trinity within ourselves and the Divine Trinity').
st_cite(deus_trinitas_fecit_hominem_ad_imaginem_suam, 'non est intelligendum quod pater fecerit hominem solum ad imaginem filii, qui est Deus, ut quidam exposuerunt, sed intelligendum est quod Deus Trinitas fecit hominem ad imaginem suam, idest totius Trinitatis', 'the sense is not that the Father made man to the image of the Son only, Who is God, as some explained it, but that the Divine Trinity made man to Its image, that is, of the whole Trinity').

%   ================================================================
%   a.6  Utrum imago Dei sit in homine solum secundum mentem.

conclusio(st(i, 93, 6), prop(a, imago_dei_in_homine, found_according_to_the_mind_only)).

ratio(st(i, 93, 6), obj(1),
      [ vir_est_imago_dei - prop(a, imago_dei_in_homine, what_man_essentially_is),
        vir_non_est_solum_mens - prop(e, what_man_essentially_is, found_according_to_the_mind_only) ],
      prop(e, imago_dei_in_homine, found_according_to_the_mind_only)).
ratio(st(i, 93, 6), obj(2),
      [ ad_imaginem_dei_creavit_illum_masculum_et_feminam - prop(a, imago_dei_in_homine, an_image_spoken_of_together_with_male_and_female),
        distinctio_masculi_et_feminae_est_secundum_corpus - prop(e, an_image_spoken_of_together_with_male_and_female, found_according_to_the_mind_only) ],
      prop(e, imago_dei_in_homine, found_according_to_the_mind_only)).
ratio(st(i, 93, 6), obj(3),
      [ imago_praecipue_attenditur_secundum_figuram - prop(a, imago_dei_in_homine, found_chiefly_in_the_shape),
        figura_ad_corpus_pertinet - prop(e, found_chiefly_in_the_shape, found_according_to_the_mind_only) ],
      prop(e, imago_dei_in_homine, found_according_to_the_mind_only)).
%   "Pari ratione": Augustine's threefold vision is granted, the step
%   from the intellectual vision to the others is denied.
ratio(st(i, 93, 6), obj(4),
      [ pari_ratione_et_in_aliis_visionibus - if(prop(a, imago_dei_in_homine, found_in_a_trinity_of_the_intellectual_vision), prop(e, imago_dei_in_homine, found_according_to_the_mind_only)),
        triplex_visio_invenitur_in_nobis - prop(a, imago_dei_in_homine, found_in_a_trinity_of_the_intellectual_vision) ],
      prop(e, imago_dei_in_homine, found_according_to_the_mind_only)).
ratio(st(i, 93, 6), sed_contra,
      [ esse_ad_imaginem_dei_pertinet_solum_ad_mentem - prop(a, imago_dei_in_homine, found_according_to_the_mind_only) ],
      prop(a, imago_dei_in_homine, found_according_to_the_mind_only)).
%   In all creatures there is some likeness of God, in the rational
%   creature alone by way of image, in others by way of trace; and the
%   rational creature excels the others by intellect or mind; so the
%   image is in it only by the mind, its other parts bearing a trace.
ratio(st(i, 93, 6), respondeo,
      [ id_in_quo_creatura_rationalis_excedit_est_mens - prop(a, imago_dei_in_homine, found_in_that_whereby_the_rational_creature_excels_the_others),
        nec_in_rationali_creatura_invenitur_imago_nisi_secundum_mentem - prop(a, found_in_that_whereby_the_rational_creature_excels_the_others, found_according_to_the_mind_only) ],
      prop(a, imago_dei_in_homine, found_according_to_the_mind_only)).
%   Ad 1: man is called the image of God not as being essentially an
%   image, but because God's image is impressed on his mind, as a coin
%   is the king's image.
ratio(st(i, 93, 6), ad(1),
      [ homo_non_essentialiter_est_imago - prop(e, imago_dei_in_homine, what_man_essentially_is) ],
      prop(e, imago_dei_in_homine, what_man_essentially_is)).
%   Ad 2: Scripture added "male and female" not because the image is in
%   the distinction of sex, but because it is common to both sexes,
%   being in the mind, where there is no distinction of sex.
ratio(st(i, 93, 6), ad(2),
      [ imago_dei_utrique_sexui_est_communis - prop(a, imago_dei_in_homine, common_to_both_sexes_as_being_in_the_mind) ],
      prop(a, imago_dei_in_homine, common_to_both_sexes_as_being_in_the_mind)).
%   Ad 3: the image is not in the bodily shape; but the upright human
%   body represents the image in the soul by way of a trace.
ratio(st(i, 93, 6), ad(3),
      [ imago_dei_non_accipitur_secundum_figuram_corpoream - prop(e, imago_dei_in_homine, found_chiefly_in_the_shape) ],
      prop(e, imago_dei_in_homine, found_chiefly_in_the_shape)).
%   Ad 4: there is a trinity in the bodily and in the imaginary vision,
%   but each falls short of the divine image: the species is outside the
%   soul or adventitious to it, the vision proceeds from the sense or
%   imagination too, and the intention of the will does not proceed from
%   the two.
ratio(st(i, 93, 6), ad(4),
      [ utraque_trinitas_deficit_a_ratione_divinae_imaginis - prop(a, trinitas_visionis_corporalis_et_imaginariae, falling_short_of_the_divine_image) ],
      prop(a, trinitas_visionis_corporalis_et_imaginariae, falling_short_of_the_divine_image)).

solutio(st(i, 93, 6), 1, nego(vir_est_imago_dei)).
solutio(st(i, 93, 6), 2, distinguo(distinctio_masculi_et_feminae_est_secundum_corpus, sensus(si_imago_secundum_distinctionem_sexuum_attenderetur), sensus(quia_imago_utrique_sexui_communis_est))).
solutio(st(i, 93, 6), 3, nego(imago_praecipue_attenditur_secundum_figuram)).
solutio(st(i, 93, 6), 4, nego(pari_ratione_et_in_aliis_visionibus)).

st_cite(vir_est_imago_dei, 'dicit enim apostolus, I ad Cor. XI, quod vir est imago Dei', 'for the Apostle says (1 Cor. 11:7) that "the man is the image... of God."').
st_cite(vir_non_est_solum_mens, 'sed vir non est solum mens', 'but man is not only mind').
st_cite(ad_imaginem_dei_creavit_illum_masculum_et_feminam, 'creavit Deus hominem ad imaginem suam, ad imaginem Dei creavit illum, masculum et feminam creavit eos', 'God created man to His own image; to the image of God He created him; male and female He created them').
st_cite(distinctio_masculi_et_feminae_est_secundum_corpus, 'sed distinctio masculi et feminae est secundum corpus', 'but the distinction of male and female is in the body').
st_cite(imago_praecipue_attenditur_secundum_figuram, 'imago praecipue videtur attendi secundum figuram', 'an image seems to apply principally to the shape of a thing').
st_cite(figura_ad_corpus_pertinet, 'sed figura ad corpus pertinet', 'but shape belongs to the body').
st_cite(pari_ratione_et_in_aliis_visionibus, 'si ergo secundum visionem intellectualem, quae ad mentem pertinet, est aliqua Trinitas in nobis, secundum quam sumus ad imaginem Dei; pari ratione et in aliis visionibus', 'therefore, if in the intellectual vision that belongs to the mind there exists in us a trinity by reason of which we are made to the image of God, for the like reason there must be another trinity in the others').
st_cite(triplex_visio_invenitur_in_nobis, 'triplex visio invenitur in nobis, scilicet corporalis, spiritualis sive imaginaria, et intellectualis', 'there is a threefold vision in us, "corporeal," "spiritual," or imaginary, and "intellectual."').
st_cite(esse_ad_imaginem_dei_pertinet_solum_ad_mentem, 'renovamini spiritu mentis vestrae ... Esse ergo ad imaginem Dei pertinet solum ad mentem', 'Be renewed in the spirit of your mind ... Therefore to be to the image of God belongs to the mind only').
st_cite(id_in_quo_creatura_rationalis_excedit_est_mens, 'in sola creatura rationali invenitur similitudo Dei per modum imaginis ... Id autem in quo creatura rationalis excedit alias creaturas, est intellectus sive mens', 'in the rational creature alone we find a likeness of "image" ... Now the intellect or mind is that whereby the rational creature excels other creatures').
st_cite(nec_in_rationali_creatura_invenitur_imago_nisi_secundum_mentem, 'unde relinquitur quod nec in ipsa rationali creatura invenitur Dei imago, nisi secundum mentem', 'wherefore this image of God is not found even in the rational creature except in the mind').
st_cite(homo_non_essentialiter_est_imago, 'homo dicitur imago Dei, non quia ipse essentialiter sit imago, sed quia in eo est Dei imago impressa secundum mentem; sicut denarius dicitur imago Caesaris, inquantum habet Caesaris imaginem', 'man is called to the image of God; not that he is essentially an image; but that the image of God is impressed on his mind; as a coin is an image of the king, as having the image of the king').
st_cite(imago_dei_utrique_sexui_est_communis, 'non ut imago Dei secundum distinctiones sexuum attendatur; sed quia imago Dei utrique sexui est communis, cum sit secundum mentem, in qua non est distinctio sexuum', 'not to imply that the image of God came through the distinction of sex, but that the image of God belongs to both sexes, since it is in the mind, wherein there is no sexual distinction').
st_cite(imago_dei_non_accipitur_secundum_figuram_corpoream, 'quamvis imago Dei in homine non accipiatur secundum figuram corpoream', 'although the image of God in man is not to be found in his bodily shape').
st_cite(utraque_trinitas_deficit_a_ratione_divinae_imaginis, 'tam in visione corporali quam in visione imaginaria invenitur quaedam Trinitas ... Sed utraque Trinitas deficit a ratione divinae imaginis', 'both in the corporeal and in the imaginary vision we may find a trinity ... But each of these trinities falls short of the Divine image').

%   ================================================================
%   a.7  Utrum imago Dei inveniatur in anima secundum actus.

conclusio(st(i, 93, 7), prop(a, imago_trinitatis_in_anima, found_first_and_chiefly_in_the_acts_of_the_soul)).

ratio(st(i, 93, 7), obj(1),
      [ homo_factus_est_ad_imaginem_secundum_quod_sumus_et_nos_esse_novimus - prop(a, imago_trinitatis_in_anima, found_in_our_being_knowing_and_loving_our_being),
        esse_non_significat_actum - prop(e, found_in_our_being_knowing_and_loving_our_being, found_first_and_chiefly_in_the_acts_of_the_soul) ],
      prop(e, imago_trinitatis_in_anima, found_first_and_chiefly_in_the_acts_of_the_soul)).
ratio(st(i, 93, 7), obj(2),
      [ augustinus_assignat_imaginem_secundum_mentem_notitiam_et_amorem - prop(a, imago_trinitatis_in_anima, found_in_mind_knowledge_and_love),
        mens_non_significat_actum - prop(e, found_in_mind_knowledge_and_love, found_first_and_chiefly_in_the_acts_of_the_soul) ],
      prop(e, imago_trinitatis_in_anima, found_first_and_chiefly_in_the_acts_of_the_soul)).
ratio(st(i, 93, 7), obj(3),
      [ augustinus_assignat_imaginem_secundum_memoriam_intelligentiam_et_voluntatem - prop(a, imago_trinitatis_in_anima, found_in_memory_understanding_and_will),
        haec_tria_sunt_vires_naturales_animae - prop(e, found_in_memory_understanding_and_will, found_first_and_chiefly_in_the_acts_of_the_soul) ],
      prop(e, imago_trinitatis_in_anima, found_first_and_chiefly_in_the_acts_of_the_soul)).
ratio(st(i, 93, 7), obj(4),
      [ imago_trinitatis_semper_manet_in_anima - prop(a, imago_trinitatis_in_anima, always_remaining_in_the_soul),
        actus_non_semper_manet - prop(e, always_remaining_in_the_soul, found_first_and_chiefly_in_the_acts_of_the_soul) ],
      prop(e, imago_trinitatis_in_anima, found_first_and_chiefly_in_the_acts_of_the_soul)).
ratio(st(i, 93, 7), sed_contra,
      [ trinitas_in_mente_debet_attendi_secundum_actualem_visionem - prop(a, imago_trinitatis_in_anima, found_first_and_chiefly_in_the_acts_of_the_soul) ],
      prop(a, imago_trinitatis_in_anima, found_first_and_chiefly_in_the_acts_of_the_soul)).
%   An image needs a representation of the species; the divine Persons
%   are distinguished by the procession of the Word from the Speaker and
%   of Love connecting both; and in our soul a word cannot be without
%   actual thought.  So the image is first in the acts, as from our
%   knowledge we form an inner word by thinking and break forth into
%   love; secondarily in the powers, and still more in the habits, where
%   the acts are virtually.
ratio(st(i, 93, 7), respondeo,
      [ divinae_personae_distinguuntur_secundum_processionem_verbi_et_amoris - prop(a, imago_trinitatis_in_anima, a_representation_of_the_procession_of_word_and_love),
        verbum_in_anima_sine_actuali_cogitatione_esse_non_potest - prop(a, a_representation_of_the_procession_of_word_and_love, found_first_and_chiefly_in_the_acts_of_the_soul) ],
      prop(a, imago_trinitatis_in_anima, found_first_and_chiefly_in_the_acts_of_the_soul)).
%   Ad 1: our being bears God's image as proper to us above the other
%   animals, that is, as we have a mind: the same trinity as mind,
%   knowledge and love.
ratio(st(i, 93, 7), ad(1),
      [ esse_nostrum_ad_imaginem_pertinet_inquantum_mentem_habemus - prop(a, imago_trinitatis_in_anima, found_in_our_being_as_we_have_a_mind) ],
      prop(a, imago_trinitatis_in_anima, found_in_our_being_as_we_have_a_mind)).
%   Ad 2: Augustine first found the trinity in the mind; but since the
%   mind in a way does not know itself, he took memory, understanding
%   and will, as though the first assignment were somewhat deficient.
%   Ad 3: by understanding and will Augustine means actual understanding
%   and will; memory, understanding and will are not three powers.
ratio(st(i, 93, 7), ad(3),
      [ in_tribus_illis_imago_cognoscitur - prop(a, imago_trinitatis_in_anima, found_in_memory_understanding_and_will),
        imaginem_potius_ponit_in_intelligentia_et_voluntate_actuali - prop(a, imago_trinitatis_in_anima, found_first_and_chiefly_in_the_acts_of_the_soul) ],
      prop(i, found_in_memory_understanding_and_will, found_first_and_chiefly_in_the_acts_of_the_soul)).
%   Ad 4: the acts, though not always in themselves, remain always in
%   their principles, the powers and habits.
ratio(st(i, 93, 7), ad(4),
      [ actus_manent_semper_in_suis_principiis - prop(a, imago_trinitatis_in_anima, remaining_in_the_principles_of_its_acts) ],
      prop(a, imago_trinitatis_in_anima, remaining_in_the_principles_of_its_acts)).

solutio(st(i, 93, 7), 1, distinguo(esse_non_significat_actum, sensus(de_esse_absolute_sumpto), sensus(de_esse_nostro_inquantum_mentem_habemus))).
solutio(st(i, 93, 7), 2, distinguo(augustinus_assignat_imaginem_secundum_mentem_notitiam_et_amorem, sensus(secundum_primam_assignationem_quodammodo_deficientem), sensus(secundum_potiorem_assignationem))).
solutio(st(i, 93, 7), 3, nego(haec_tria_sunt_vires_naturales_animae)).
solutio(st(i, 93, 7), 4, distinguo(actus_non_semper_manet, sensus(de_actibus_in_seipsis), sensus(de_actibus_prout_manent_in_suis_principiis))).

st_cite(homo_factus_est_ad_imaginem_secundum_quod_sumus_et_nos_esse_novimus, 'homo factus est ad imaginem Dei, secundum quod sumus, et nos esse novimus, et id esse ac nosse diligimus', 'man was made to God''s image, inasmuch as we exist and know that we exist, and love this existence and knowledge').
st_cite(esse_non_significat_actum, 'sed esse non significat actum', 'but to exist does not signify an act').
st_cite(augustinus_assignat_imaginem_secundum_mentem_notitiam_et_amorem, 'Augustinus, in IX de Trin., assignat imaginem Dei in anima secundum haec tria, quae sunt mens, notitia et amor', 'Augustine (De Trin. ix, 4) assigns God''s image in the soul to these three things').
st_cite(mens_non_significat_actum, 'mens autem non significat actum; sed magis potentiam, vel etiam essentiam intellectivae animae', 'but mind does not signify an act, but rather the power or the essence of the intellectual soul').
st_cite(augustinus_assignat_imaginem_secundum_memoriam_intelligentiam_et_voluntatem, 'Augustinus, X de Trin., assignat imaginem Trinitatis in anima secundum memoriam, intelligentiam et voluntatem', 'Augustine (De Trin. x, 11) assigns the image of the Trinity in the soul to "memory, understanding, and will."').
st_cite(haec_tria_sunt_vires_naturales_animae, 'sed haec tria sunt vires naturales animae, ut Magister dicit', 'but these three are "natural powers of the soul," as the Master of the Sentences says').
st_cite(imago_trinitatis_semper_manet_in_anima, 'imago Trinitatis semper manet in anima', 'the image of the Trinity always remains in the soul').
st_cite(actus_non_semper_manet, 'sed actus non semper manet', 'but an act does not always remain').
st_cite(trinitas_in_mente_debet_attendi_secundum_actualem_visionem, 'Augustinus, XI de Trin., assignat Trinitatem in inferioribus animae partibus secundum actualem visionem sensibilem et imaginariam. Ergo et Trinitas quae est in mente, secundum quam homo est ad imaginem Dei, debet attendi secundum actualem visionem', 'Augustine (De Trin. xi, 2 seqq.) assigns the trinity in the lower part of the soul, in relation to the actual vision, whether sensible or imaginative. Therefore, also, the trinity in the mind, by reason of which man is like to God''s image, must be referred to actual vision').
st_cite(divinae_personae_distinguuntur_secundum_processionem_verbi_et_amoris, 'ad rationem imaginis pertinet aliqualis repraesentatio speciei ... Divinae autem personae distinguuntur secundum processionem verbi a dicente, et amoris connectentis utrumque', 'a certain representation of the species belongs to the nature of an image ... Now the Divine Persons are distinct from each other by reason of the procession of the Word from the Speaker, and the procession of Love connecting Both').
st_cite(verbum_in_anima_sine_actuali_cogitatione_esse_non_potest, 'verbum autem in anima nostra sine actuali cogitatione esse non potest ... Et ideo primo et principaliter attenditur imago Trinitatis in mente secundum actus', 'but in our soul word "cannot exist without actual thought," ... Therefore, first and chiefly, the image of the Trinity is to be found in the acts of the soul').
st_cite(esse_nostrum_ad_imaginem_pertinet_inquantum_mentem_habemus, 'esse nostrum ad imaginem Dei pertinet, quod est nobis proprium supra alia animalia; quod quidem esse competit nobis inquantum mentem habemus', 'our being bears the image of God so far as if is proper to us, and excels that of the other animals, that is to say, in so far as we are endowed with a mind').
st_cite(in_tribus_illis_imago_cognoscitur, 'in tribus potius illis imago ista cognoscitur, memoria scilicet, intelligentia et voluntate', 'this image chiefly consists in these three things, memory, understanding, and will').
st_cite(imaginem_potius_ponit_in_intelligentia_et_voluntate_actuali, 'ex quo patet quod imaginem divinae Trinitatis potius ponit in intelligentia et voluntate actuali, quam secundum quod sunt in habituali retentione memoriae', 'from which it is clear that he places the image of the Divine Trinity more in actual understanding and will, than in these as existing in the habitual retention of the memory').
st_cite(actus_manent_semper_in_suis_principiis, 'actus, etsi non semper maneant in seipsis, manent tamen semper in suis principiis, scilicet potentiis et habitibus', 'these acts, although not always actually existing, yet ever exist in their principles, the habits and powers').

%   ================================================================
%   a.8  Utrum imago divinae Trinitatis sit in anima solum per
%        comparationem ad obiectum quod est Deus.

conclusio(st(i, 93, 8), prop(a, imago_trinitatis_in_anima, found_only_by_comparison_with_god_as_its_object)).

ratio(st(i, 93, 8), obj(1),
      [ imago_trinitatis_invenitur_secundum_quod_verbum_procedit_a_dicente - prop(a, imago_trinitatis_in_anima, found_wherever_a_word_proceeds_from_the_speaker_and_love_from_both),
        hoc_invenitur_in_nobis_secundum_quodcumque_obiectum - prop(e, found_wherever_a_word_proceeds_from_the_speaker_and_love_from_both, found_only_by_comparison_with_god_as_its_object) ],
      prop(e, imago_trinitatis_in_anima, found_only_by_comparison_with_god_as_its_object)).
ratio(st(i, 93, 8), obj(2),
      [ cum_quaerimus_in_anima_trinitatem_in_tota_quaerimus - prop(a, imago_trinitatis_in_anima, sought_in_the_whole_soul_with_its_reasoning_on_temporal_things),
        ergo_etiam_secundum_temporalia_obiecta_invenitur_imago - prop(e, sought_in_the_whole_soul_with_its_reasoning_on_temporal_things, found_only_by_comparison_with_god_as_its_object) ],
      prop(e, imago_trinitatis_in_anima, found_only_by_comparison_with_god_as_its_object)).
ratio(st(i, 93, 8), obj(3),
      [ non_erit_imago_dei_in_homine_secundum_naturam - if(prop(a, imago_trinitatis_in_anima, found_only_by_comparison_with_god_as_its_object), prop(a, imago_trinitatis_in_anima, found_by_grace_and_not_common_to_all)),
        imago_est_omnibus_communis - prop(e, imago_trinitatis_in_anima, found_by_grace_and_not_common_to_all) ],
      prop(e, imago_trinitatis_in_anima, found_only_by_comparison_with_god_as_its_object)).
ratio(st(i, 93, 8), obj(4),
      [ sancti_maxime_conformantur_imagini_secundum_visionem_gloriae - prop(a, imago_trinitatis_in_anima, perfected_in_the_vision_of_glory),
        secundum_visionem_gloriae_temporalia_cognoscuntur - prop(e, perfected_in_the_vision_of_glory, found_only_by_comparison_with_god_as_its_object) ],
      prop(e, imago_trinitatis_in_anima, found_only_by_comparison_with_god_as_its_object)).
ratio(st(i, 93, 8), sed_contra,
      [ imago_est_in_mente_quia_potest_meminisse_intelligere_et_amare_deum - prop(a, imago_trinitatis_in_anima, found_only_by_comparison_with_god_as_its_object) ],
      prop(a, imago_trinitatis_in_anima, found_only_by_comparison_with_god_as_its_object)).
%   The image must represent the divine Persons by a representation of
%   species; the Word of God is born of God's knowledge of Himself, and
%   Love proceeds as He loves Himself; diversity of objects diversifies
%   the species of word and love; so the image is in the word conceived
%   of the knowledge of God and the love derived from it, as the soul is
%   borne, or can be, towards God, directly or, as in a mirror,
%   indirectly.
ratio(st(i, 93, 8), respondeo,
      [ diversitas_obiectorum_diversificat_speciem_verbi_et_amoris - prop(a, imago_trinitatis_in_anima, found_in_a_word_and_love_alike_in_species_to_the_word_and_love_in_god),
        attenditur_divina_imago_secundum_verbum_conceptum_de_dei_notitia - prop(a, found_in_a_word_and_love_alike_in_species_to_the_word_and_love_in_god, found_only_by_comparison_with_god_as_its_object) ],
      prop(a, imago_trinitatis_in_anima, found_only_by_comparison_with_god_as_its_object)).
%   Ad 1: it is not enough that something proceed from something; we
%   must see what proceeds from what: the word of God from the knowledge
%   of God.
ratio(st(i, 93, 8), ad(1),
      [ verbum_dei_procedit_a_notitia_de_deo - prop(a, imago_trinitatis_in_anima, found_in_the_word_of_god_proceeding_from_knowledge_of_god) ],
      prop(a, imago_trinitatis_in_anima, found_in_the_word_of_god_proceeding_from_knowledge_of_god)).
%   Ad 2: in the part of reason about temporal things a trinity may be
%   found, but not the image of God, this knowledge being adventitious
%   to the soul.
%   Ad 3: meritorious knowledge and love of God are by grace only; but
%   there is a natural knowledge and love of God, and it is natural that
%   the mind can use reason to understand God; so the image always
%   abides, clouded, disfigured, or bright.
ratio(st(i, 93, 8), ad(3),
      [ est_aliqua_dei_cognitio_et_dilectio_naturalis - prop(a, imago_trinitatis_in_anima, found_in_a_natural_knowledge_and_love_of_god) ],
      prop(a, imago_trinitatis_in_anima, found_in_a_natural_knowledge_and_love_of_god)).
%   Ad 4: in the vision of glory temporal things will be seen in God
%   Himself, and so that vision will belong to God's image.

solutio(st(i, 93, 8), 1, distinguo(imago_trinitatis_invenitur_secundum_quod_verbum_procedit_a_dicente, sensus(quantum_ad_hoc_quod_aliquid_procedat_ab_aliquo), sensus(quantum_ad_quid_a_quo_procedat))).
solutio(st(i, 93, 8), 2, distinguo(cum_quaerimus_in_anima_trinitatem_in_tota_quaerimus, sensus(de_aliqua_trinitate_in_tota_anima), sensus(de_imagine_dei))).
solutio(st(i, 93, 8), 3, nego(non_erit_imago_dei_in_homine_secundum_naturam)).
solutio(st(i, 93, 8), 4, distinguo(secundum_visionem_gloriae_temporalia_cognoscuntur, sensus(si_temporalia_viderentur_in_seipsis), sensus(si_temporalia_videantur_in_ipso_deo))).

st_cite(imago_trinitatis_invenitur_secundum_quod_verbum_procedit_a_dicente, 'imago enim divinae Trinitatis invenitur in anima, sicut dictum est, secundum quod verbum in nobis procedit a dicente et amor ab utroque', 'for the image of the Divine Trinity is to be found in the soul, as shown above ... according as the word in us proceeds from the speaker; and love from both').
st_cite(hoc_invenitur_in_nobis_secundum_quodcumque_obiectum, 'sed hoc invenitur in nobis secundum quodcumque obiectum', 'but this is to be found in us as regards any object').
st_cite(cum_quaerimus_in_anima_trinitatem_in_tota_quaerimus, 'cum quaerimus in anima Trinitatem, in tota quaerimus, non separantes actionem rationalem in temporalibus a contemplatione aeternorum', 'when we seek trinity in the soul, we seek it in the whole of the soul, without separating the process of reasoning in temporal matters from the consideration of things eternal').
st_cite(ergo_etiam_secundum_temporalia_obiecta_invenitur_imago, 'ergo etiam secundum temporalia obiecta invenitur imago Trinitatis in anima', 'therefore the image of the Trinity is to be found in the soul, even as regards temporal objects').
st_cite(non_erit_imago_dei_in_homine_secundum_naturam, 'quod Deum intelligamus et amemus, convenit nobis secundum gratiae donum. Si igitur secundum memoriam, intelligentiam et voluntatem seu dilectionem Dei, attendatur imago Trinitatis in anima, non erit imago Dei in homine secundum naturam, sed secundum gratiam. Et sic non erit omnibus communis', 'it is by grace that we can know and love God. If, therefore, the image of the Trinity is found in the soul by reason of the memory, understanding, and will or love of God, this image is not in man by nature but by grace, and thus is not common to all').
st_cite(imago_est_omnibus_communis, '(implicitum:) imago Dei est in homine secundum naturam, omnibus communis', '(implicit:) the image of God is in man by nature, common to all').
st_cite(sancti_maxime_conformantur_imagini_secundum_visionem_gloriae, 'sancti qui sunt in patria, maxime conformantur imagini Dei secundum gloriae visionem', 'the saints in heaven are most perfectly conformed to the image of God by the beatific vision').
st_cite(secundum_visionem_gloriae_temporalia_cognoscuntur, 'sed secundum visionem gloriae temporalia cognoscuntur', 'but temporal things are known by the beatific vision').
st_cite(imago_est_in_mente_quia_potest_meminisse_intelligere_et_amare_deum, 'non propterea est Dei imago in mente, quia sui meminit, et intelligit et diligit se, sed quia potest etiam meminisse, intelligere et amare Deum, a quo facta est. Multo igitur minus secundum alia obiecta attenditur imago Dei in mente', 'The image of God exists in the mind, not because it has a remembrance of itself, loves itself, and understands itself; but because it can also remember, understand, and love God by Whom it was made." Much less, therefore, is the image of God in the soul, in respect of other objects').
st_cite(diversitas_obiectorum_diversificat_speciem_verbi_et_amoris, 'verbum autem Dei nascitur de Deo secundum notitiam sui ipsius, et amor procedit a Deo secundum quod seipsum amat. Manifestum est autem quod diversitas obiectorum diversificat speciem verbi et amoris', 'moreover the Word of God is born of God by the knowledge of Himself; and Love proceeds from God according as He loves Himself. But it is clear that diversity of objects diversifies the species of word and love').
st_cite(attenditur_divina_imago_secundum_verbum_conceptum_de_dei_notitia, 'attenditur igitur divina imago in homine secundum verbum conceptum de Dei notitia, et amorem exinde derivatum', 'hence we refer the Divine image in man to the verbal concept born of the knowledge of God, and to the love derived therefrom').
st_cite(verbum_dei_procedit_a_notitia_de_deo, 'ad rationem imaginis, non solum oportet attendere quod aliquid procedat ab aliquo; sed etiam quid a quo procedat, scilicet quod verbum Dei procedit a notitia de Deo', 'for the notion of an image it is not enough that something proceed from another, but it is also necessary to observe what proceeds and whence it proceeds; namely, that what is Word of God proceeds from knowledge of God').
st_cite(est_aliqua_dei_cognitio_et_dilectio_naturalis, 'est tamen aliqua Dei cognitio et dilectio naturalis ... Et hoc etiam ipsum naturale est, quod mens ad intelligendum Deum ratione uti potest', 'yet there is a certain natural knowledge and love ... This, too, is natural that the mind, in order to understand God, can make use of reason').

%   ================================================================
%   a.9  Utrum similitudo convenienter ab imagine distinguatur.

conclusio(st(i, 93, 9), prop(a, distinctio_similitudinis_ab_imagine, fitting)).

ratio(st(i, 93, 9), obj(1),
      [ similitudo_comparatur_ad_imaginem_ut_genus_ad_speciem - prop(a, distinctio_similitudinis_ab_imagine, a_distinction_of_a_genus_from_its_species),
        genus_non_convenienter_distinguitur_a_specie - prop(e, a_distinction_of_a_genus_from_its_species, fitting) ],
      prop(e, distinctio_similitudinis_ab_imagine, fitting)).
ratio(st(i, 93, 9), obj(2),
      [ similitudo_est_in_essentia_quia_est_immortalis - prop(a, distinctio_similitudinis_ab_imagine, a_distinction_placing_likeness_in_the_essence_as_immortal_and_indivisible),
        ad_repraesentationem_essentiae_pertinet_immortalitas - prop(e, a_distinction_placing_likeness_in_the_essence_as_immortal_and_indivisible, fitting) ],
      prop(e, distinctio_similitudinis_ab_imagine, fitting)).
ratio(st(i, 93, 9), obj(3),
      [ similitudo_secundum_innocentiam_et_iustitiam - prop(a, distinctio_similitudinis_ab_imagine, a_distinction_placing_likeness_in_innocence_and_righteousness),
        innocentia_et_iustitia_ad_gratiam_pertinent - prop(e, a_distinction_placing_likeness_in_innocence_and_righteousness, fitting) ],
      prop(e, distinctio_similitudinis_ab_imagine, fitting)).
ratio(st(i, 93, 9), obj(4),
      [ similitudo_in_dilectione_virtutis - prop(a, distinctio_similitudinis_ab_imagine, a_distinction_placing_likeness_in_the_love_of_virtue),
        amor_virtutis_ad_voluntatem_pertinet_quae_est_pars_imaginis - prop(e, a_distinction_placing_likeness_in_the_love_of_virtue, fitting) ],
      prop(e, distinctio_similitudinis_ab_imagine, fitting)).
ratio(st(i, 93, 9), sed_contra,
      [ si_una_res_esset_unum_nomen_sufficere_potuisset - prop(a, distinctio_similitudinis_ab_imagine, fitting) ],
      prop(a, distinctio_similitudinis_ab_imagine, fitting)).
%   Likeness is a kind of unity, and one, a transcendental, is common to
%   all and adapted to each; so, like the good, likeness is compared to
%   the image both as its preamble, being more common, and as following
%   it, signifying its perfection: in these two ways it is distinguished
%   from the image.
ratio(st(i, 93, 9), respondeo,
      [ similitudo_potest_ab_imagine_distingui_dupliciter - prop(a, distinctio_similitudinis_ab_imagine, a_distinction_of_likeness_as_preamble_to_the_image_or_as_its_perfection),
        unum_cum_sit_de_transcendentibus_ad_singula_potest_aptari - prop(a, a_distinction_of_likeness_as_preamble_to_the_image_or_as_its_perfection, fitting) ],
      prop(a, distinctio_similitudinis_ab_imagine, fitting)).
%   Ad 1: likeness is not distinguished from image by the common notion
%   of likeness, which the image includes, but as some likeness falls
%   short of the image or perfects it.
%   Ad 2: the soul's essence belongs to the image as representing the
%   divine essence in what is proper to the intellectual nature, not in
%   conditions following being in general, as simplicity and
%   indissolubility.
%   Ad 3: some virtues are natural to the soul, at least in their seeds;
%   and nothing forbids what is called image in one assignment being
%   called likeness in another.
%   Ad 4: the love of the word, which is knowledge loved, belongs to the
%   image; the love of virtue, like virtue, to likeness.

solutio(st(i, 93, 9), 1, distinguo(similitudo_comparatur_ad_imaginem_ut_genus_ad_speciem, sensus(secundum_communem_rationem_similitudinis), sensus(secundum_quod_aliqua_similitudo_deficit_ab_imagine_vel_est_eius_perfectiva))).
solutio(st(i, 93, 9), 2, distinguo(ad_repraesentationem_essentiae_pertinet_immortalitas, sensus(si_immortalitas_et_indivisibilitas_essent_propria_intellectualis_naturae), sensus(cum_sint_conditiones_consequentes_ens_in_communi))).
solutio(st(i, 93, 9), 3, distinguo(innocentia_et_iustitia_ad_gratiam_pertinent, sensus(si_virtutes_tantum_ad_gratiam_pertinerent), sensus(cum_quaedam_virtutes_naturaliter_insint_animae))).
solutio(st(i, 93, 9), 4, distinguo(amor_virtutis_ad_voluntatem_pertinet_quae_est_pars_imaginis, sensus(de_dilectione_verbi_quod_est_amata_notitia), sensus(de_dilectione_virtutis))).

st_cite(similitudo_comparatur_ad_imaginem_ut_genus_ad_speciem, 'sed similitudo comparatur ad imaginem, ut genus ad speciem, quia ubi est imago, ibi est continuo similitudo, sed non convertitur', 'now, "likeness" is to "image" as genus to species: because, "where there is image, forthwith there is likeness, but not conversely"').
st_cite(genus_non_convenienter_distinguitur_a_specie, 'genus enim non convenienter distinguitur a specie', 'for "genus" is not properly distinguished from "species."').
st_cite(similitudo_est_in_essentia_quia_est_immortalis, '(implicitum:) dicitur quod similitudo est in essentia, quia est immortalis et indivisibilis; imago autem in aliis', '(implicit:) it is said that the likeness is in the essence because it is immortal and indivisible; whereas the image is in other things').
st_cite(ad_repraesentationem_essentiae_pertinet_immortalitas, 'ratio imaginis attenditur non solum secundum repraesentationem divinarum personarum, sed etiam secundum repraesentationem divinae essentiae, ad quam repraesentationem pertinet immortalitas et indivisibilitas', 'the nature of the image consists not only in the representation of the Divine Persons, but also in the representation of the Divine Essence, to which representation belong immortality and indivisibility').
st_cite(similitudo_secundum_innocentiam_et_iustitiam, '(implicitum:) dicitur quod imago accipitur secundum memoriam, intelligentiam et voluntatem; similitudo autem secundum innocentiam et iustitiam', '(implicit:) it is said that the image is taken from the memory, the understanding and the will, while the likeness is from innocence and righteousness').
st_cite(innocentia_et_iustitia_ad_gratiam_pertinent, 'imago Dei in homine est triplex, scilicet naturae, gratiae et gloriae, ut supra habitum est. Sed innocentia et iustitia ad gratiam pertinent', 'the image of God in man is threefold ... the image of nature, of grace, and of glory, as above explained ... But innocence and righteousness belong to grace').
st_cite(similitudo_in_dilectione_virtutis, '(implicitum:) dicitur quod imago sit in cognitione veritatis, similitudo in dilectione virtutis', '(implicit:) it is said that the image consists in the knowledge of truth, and the likeness in the love of virtue').
st_cite(amor_virtutis_ad_voluntatem_pertinet_quae_est_pars_imaginis, 'cognitio veritatis ad intelligentiam pertinet, amor autem virtutis ad voluntatem, quae sunt duae partes imaginis', 'knowledge of truth belongs to the intellect, and love of virtue to the will; which two things are parts of the image').
st_cite(si_una_res_esset_unum_nomen_sufficere_potuisset, 'sunt qui non frustra intelligunt duo dicta esse ad imaginem et similitudinem; cum, si una res esset, unum nomen sufficere potuisset', 'Some consider that these two were mentioned not without reason, namely "image" and "likeness," since, if they meant the same, one would have sufficed').
st_cite(similitudo_potest_ab_imagine_distingui_dupliciter, 'sic ergo similitudo potest ab imagine distingui dupliciter. Uno modo, prout est praeambula ad ipsam, et in pluribus existens ... Alio modo potest considerari similitudo, secundum quod significat imaginis expressionem et perfectionem', 'thus likeness may be distinguished from image in two ways: first as its preamble and existing in more things ... But likeness may be considered in another way, as signifying the expression and perfection of the image').
st_cite(unum_cum_sit_de_transcendentibus_ad_singula_potest_aptari, 'similitudo quaedam unitas est ... Unum autem, cum sit de transcendentibus, et commune est omnibus, et ad singula potest aptari; sicut et bonum et verum', 'likeness is a kind of unity ... Now, since "one" is a transcendental, it is both common to all, and adapted to each single thing, just as the good and the true').
