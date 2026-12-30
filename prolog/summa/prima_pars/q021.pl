/*  summa/prima_pars/q021.pl -- I q.21, De iustitia et misericordia
    Dei: the arguments of the four articles.

    Commutative justice, in mutual giving and receiving, does not
    belong to God; distributive justice, giving to each according to
    its dignity, does, as the order of the universe shows (a.1).  His
    justice, which sets up an order in things conformable to His wisdom,
    which is His law, is fittingly called truth (a.2).  Mercy is to be
    attributed to Him most of all, as to its effect, dispelling defect,
    not as to the affection of passion (a.3).  In every work of God
    there is justice, as He does all things in fitting order and
    proportion, and mercy, as every work is rooted at first in His
    goodness alone (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum in Deo sit iustitia.

conclusio(st(i, 21, 1), prop(e, god, having_commutative_justice)).
conclusio(st(i, 21, 1), prop(a, god, having_distributive_justice)).
conclusio(st(i, 21, 1), prop(a, god, having_justice)).

ratio(st(i, 21, 1), obj(1),
      [ iustitia_contra_temperantiam - if(prop(e, god, having_temperance), prop(e, god, having_justice)),
        temperantia_non_in_deo - prop(e, god, having_temperance) ],
      prop(e, god, having_justice)).
ratio(st(i, 21, 1), obj(2),
      [ pro_libito_voluntatis - prop(e, doing_all_things_at_the_pleasure_of_his_will, having_justice),
        secundum_consilium_suae_voluntatis - prop(a, god, doing_all_things_at_the_pleasure_of_his_will) ],
      prop(e, god, having_justice)).
ratio(st(i, 21, 1), obj(3),
      [ actus_iustitiae_reddere_debitum - prop(a, having_justice, rendering_what_is_due),
        deus_nulli_debitor - prop(e, god, rendering_what_is_due) ],
      prop(e, god, having_justice)).
ratio(st(i, 21, 1), obj(4),
      [ quidquid_in_deo_essentia - if(prop(a, god, having_justice), prop(a, iustitia_dei, the_essence_of_god)),
        iustum_actum_respicit - prop(e, iustitia_dei, the_essence_of_god) ],
      prop(e, god, having_justice)).
ratio(st(i, 21, 1), sed_contra,
      [ iustus_dominus - prop(a, god, having_justice) ],
      prop(a, god, having_justice)).
%   Commutative justice consists in mutual giving and receiving, as in
%   buying and selling; and "who hath first given to Him?"
ratio(st(i, 21, 1), respondeo(1),
      [ commutativa_in_datione_et_acceptione - prop(a, having_commutative_justice, exchanging_by_mutual_giving_and_receiving),
        quis_prior_dedit - prop(e, god, exchanging_by_mutual_giving_and_receiving) ],
      prop(e, god, having_commutative_justice)).
%   Distributive justice gives to each according to its dignity; as the
%   fitting order of a household shows such justice in its ruler, so the
%   order of the universe shows the justice of God.
ratio(st(i, 21, 1), respondeo(2),
      [ ordo_universi_demonstrat - prop(a, god, giving_to_each_according_to_its_dignity),
        distributiva_dat_unicuique - prop(a, giving_to_each_according_to_its_dignity, having_distributive_justice),
        subintellecta - prop(a, having_distributive_justice, having_justice) ],
      prop(a, god, having_distributive_justice)).
%   Ad 1: moral virtues about passions, as temperance, are attributed to
%   God only metaphorically; those about operations, as justice,
%   liberality and magnificence, are in the will, and nothing prevents
%   them from being in God, not about civil acts but about acts befitting
%   God.
ratio(st(i, 21, 1), ad(1),
      [ virtutes_circa_operationes - prop(a, iustitia_liberalitas_magnificentia, moral_virtue_about_operations_in_the_will),
        nihil_prohibet_in_deo - prop(a, moral_virtue_about_operations_in_the_will, attributable_to_god_properly) ],
      prop(a, iustitia_liberalitas_magnificentia, attributable_to_god_properly)).

solutio(st(i, 21, 1), 1, nego(iustitia_contra_temperantiam)).
%   Ad 2: God cannot will except what the ratio of His wisdom holds,
%   which is as the law of justice; we act justly by the law of a
%   superior, God is a law unto Himself.
solutio(st(i, 21, 1), 2, distinguo(pro_libito_voluntatis, sensus(voluntas_non_regulata_lege), sensus(voluntas_quae_sibi_ipsi_est_lex))).
%   Ad 3: what is due is rendered by God both to Himself, that what His
%   wisdom and will hold be fulfilled, and to creatures, what is ordered
%   to them; yet He is not a debtor, for He is not ordered to others,
%   but others to Him.
solutio(st(i, 21, 1), 3, distinguo(deus_nulli_debitor, sensus(ut_debitor_ad_alia_ordinatus), sensus(reddens_debitum_sibi_et_creaturis))).
%   Ad 4: though justice regards act, that does not exclude its being
%   the essence of God; what is of the essence can be a principle of
%   action.
solutio(st(i, 21, 1), 4, distinguo(iustum_actum_respicit, sensus(quantum_ad_hoc_quod_respicit_actum), sensus(quasi_excludatur_esse_essentiam))).

st_cite(iustitia_contra_temperantiam, 'iustitia enim contra temperantiam dividitur; temperantia autem non est in Deo; ergo nec iustitia', 'justice is divided against temperance; but temperance does not exist in God; neither then does justice').
st_cite(temperantia_non_in_deo, 'temperantia autem non est in Deo', 'temperance does not exist in God').
st_cite(pro_libito_voluntatis, 'quicumque facit omnia pro libito suae voluntatis, non secundum iustitiam operatur', 'he who does whatsoever he wills and pleases does not work according to justice').
st_cite(secundum_consilium_suae_voluntatis, 'sicut dicit apostolus, ad Ephes. I, Deus operatur omnia secundum consilium suae voluntatis', 'as the Apostle says (Eph. 1:11): God worketh all things according to the counsel of His will').
st_cite(actus_iustitiae_reddere_debitum, 'actus iustitiae est reddere debitum', 'the act of justice is to pay what is due').
st_cite(deus_nulli_debitor, 'sed Deus nulli est debitor; ergo Deo non competit iustitia', 'but God is no man\'s debtor; therefore justice does not belong to God').
st_cite(quidquid_in_deo_essentia, 'quidquid est in Deo, est eius essentia', 'whatever is in God, is His essence').
st_cite(iustum_actum_respicit, 'hoc non competit iustitiae, dicit enim Boetius, in libro de Hebdomad., quod bonum essentiam, iustum vero actum respicit', 'justice cannot belong to this, for Boethius says (De Hebdom.): good regards the essence; justice the act').
st_cite(iustus_dominus, 'dicitur in Psalmo X: iustus dominus, et iustitias dilexit', 'it is said (Ps. 10:8): the Lord is just, and hath loved justice').
st_cite(commutativa_in_datione_et_acceptione, 'una, quae consistit in mutua datione et acceptione, ut puta quae consistit in emptione et venditione; et haec dicitur a philosopho, in V Ethic., iustitia commutativa', 'one consists in mutual giving and receiving, as in buying and selling; this the Philosopher (Ethic. v) calls commutative justice').
st_cite(quis_prior_dedit, 'et haec non competit Deo, quia, ut dicit apostolus, Rom. XI: quis prior dedit illi, et retribuetur ei?', 'this does not belong to God, since, as the Apostle says (Rom. 11:35): who hath first given to Him, and recompense shall be made him?').
st_cite(ordo_universi_demonstrat, 'sicut igitur ordo congruus familiae demonstrat huiusmodi iustitiam in gubernante; ita ordo universi, qui apparet tam in rebus naturalibus quam in rebus voluntariis, demonstrat Dei iustitiam',
        'as the proper order displayed in ruling a family shows this kind of justice in the ruler, so the order of the universe, which is seen both in effects of nature and in effects of will, shows forth the justice of God').
st_cite(distributiva_dat_unicuique, 'alia, quae consistit in distribuendo, et dicitur distributiva iustitia, secundum quam aliquis gubernator vel dispensator dat unicuique secundum suam dignitatem', 'the other consists in distribution, and is called distributive justice, whereby a ruler or a steward gives to each what his rank deserves').
st_cite(virtutes_circa_operationes, 'quaedam vero virtutes morales sunt circa operationes; ut puta circa dationes et sumptus, ut iustitia et liberalitas et magnificentia; quae etiam non sunt in parte sensitiva, sed in voluntate', 'certain moral virtues are concerned with works of giving and expending, such as justice, liberality, and magnificence; and these reside not in the sensitive faculty, but in the will').
st_cite(nihil_prohibet_in_deo, 'unde nihil prohibet huiusmodi virtutes in Deo ponere, non tamen circa actiones civiles sed circa actiones Deo convenientes', 'hence there is nothing to prevent our attributing these virtues to God; although not in civil matters, but in such acts as are not unbecoming to Him').

%   ================================================================
%   a.2  Utrum iustitia Dei sit veritas.

conclusio(st(i, 21, 2), prop(a, iustitia_dei, fittingly_called_truth)).

ratio(st(i, 21, 2), obj(1),
      [ iustitia_in_voluntate - prop(a, iustitia_dei, residing_in_the_will),
        veritas_in_intellectu - prop(e, residing_in_the_will, fittingly_called_truth) ],
      prop(e, iustitia_dei, fittingly_called_truth)).
ratio(st(i, 21, 2), obj(2),
      [ veritas_alia_virtus - prop(a, fittingly_called_truth, the_virtue_of_truth),
        iustitia_non_veritas_virtus - prop(e, iustitia_dei, the_virtue_of_truth) ],
      prop(e, iustitia_dei, fittingly_called_truth)).
ratio(st(i, 21, 2), sed_contra,
      [ misericordia_et_veritas_obviaverunt - prop(a, iustitia_dei, fittingly_called_truth) ],
      prop(a, iustitia_dei, fittingly_called_truth)).
%   When the intellect is the rule and measure of things, truth consists
%   in things being equated to the intellect, as a work is true that
%   agrees with the art.  As works of art are to art, so are just works
%   to the law they agree with; and God's justice sets up an order in
%   things conformable to His wisdom, which is His law (q.16 a.1).
ratio(st(i, 21, 2), respondeo,
      [ ordo_conformis_sapientiae - prop(a, iustitia_dei, setting_up_an_order_conformable_to_his_wisdom),
        sicut_artificiata_ad_artem - prop(a, setting_up_an_order_conformable_to_his_wisdom, fittingly_called_truth) ],
      prop(a, iustitia_dei, fittingly_called_truth)).

%   Ad 1: justice, as to the law that regulates, is in the reason or
%   intellect; as to the command by which works are regulated by the
%   law, it is in the will.
solutio(st(i, 21, 2), 1, distinguo(iustitia_in_voluntate, sensus(quantum_ad_imperium), sensus(quantum_ad_legem_regulantem))).
%   Ad 2: that truth is a virtue by which one shows himself in word and
%   deed as he is, consisting in conformity of sign to signified; not in
%   conformity of effect to cause and rule, as the truth of justice.
solutio(st(i, 21, 2), 2, distinguo(veritas_alia_virtus, sensus(conformitas_signi_ad_significatum), sensus(conformitas_effectus_ad_regulam))).

st_cite(iustitia_in_voluntate, 'iustitia enim est in voluntate, est enim rectitudo voluntatis, ut dicit Anselmus', 'justice resides in the will; since, as Anselm says, it is the rectitude of the will').
st_cite(veritas_in_intellectu, 'veritas autem est in intellectu, secundum philosophum in VI Metaphys. et in VI Ethic.; ergo iustitia non pertinet ad veritatem', 'truth resides in the intellect, as the Philosopher says (Metaph. vi; Ethic. vi); therefore justice does not appertain to truth').
st_cite(veritas_alia_virtus, 'veritas, secundum philosophum in IV Ethic., est quaedam alia virtus a iustitia', 'according to the Philosopher (Ethic. iv), truth is a virtue distinct from justice').
st_cite(iustitia_non_veritas_virtus, 'non ergo veritas pertinet ad rationem iustitiae', 'truth then does not appertain to the idea of justice').
st_cite(misericordia_et_veritas_obviaverunt, 'in Psalmo LXXXIV dicitur: misericordia et veritas obviaverunt sibi; et ponitur ibi veritas pro iustitia', 'it is said (Ps. 84:11): mercy and truth have met each other; where truth stands for justice').
st_cite(ordo_conformis_sapientiae, 'iustitia igitur Dei, quae constituit ordinem in rebus conformem rationi sapientiae suae, quae est lex eius', 'the justice of God, which establishes things in the order conformable to the rule of His wisdom, which is the law of His justice').
st_cite(sicut_artificiata_ad_artem, 'sicut autem se habent artificiata ad artem, ita se habent opera iusta ad legem cui concordant; iustitia igitur Dei convenienter veritas nominatur', 'as works of art are related to art, so are works of justice related to the law with which they accord; therefore God\'s justice is suitably called truth').

%   ================================================================
%   a.3  Utrum misericordia competat Deo.

conclusio(st(i, 21, 3), prop(a, god, merciful_as_to_effect)).
conclusio(st(i, 21, 3), prop(e, god, merciful_as_to_the_affection_of_passion)).
conclusio(st(i, 21, 3), prop(a, god, merciful)).

ratio(st(i, 21, 3), obj(1),
      [ misericordia_species_tristitiae - prop(a, merciful, sorrowing_over_the_misery_of_another),
        tristitia_non_in_deo - prop(e, god, sorrowing_over_the_misery_of_another) ],
      prop(e, god, merciful)).
ratio(st(i, 21, 3), obj(2),
      [ misericordia_relaxatio_iustitiae - prop(a, merciful, relaxing_what_belongs_to_justice),
        seipsum_negare_non_potest - prop(e, god, relaxing_what_belongs_to_justice) ],
      prop(e, god, merciful)).
ratio(st(i, 21, 3), sed_contra,
      [ miserator_et_misericors - prop(a, god, merciful) ],
      prop(a, god, merciful)).
%   One is called merciful as having a sorrowful heart for another's
%   misery, and so works to dispel it as his own: this is the effect of
%   mercy.  To dispel the misery (any defect) of another belongs most of
%   all to God, the first source of goodness.
ratio(st(i, 21, 3), respondeo(1),
      [ repellere_miseriam - prop(a, god, dispelling_the_misery_of_another),
        effectus_misericordiae - prop(a, dispelling_the_misery_of_another, merciful_as_to_effect),
        subintellecta - prop(a, merciful_as_to_effect, merciful) ],
      prop(a, god, merciful_as_to_effect)).
ratio(st(i, 21, 3), respondeo(2),
      [ misericors_quasi_miserum_cor - prop(a, merciful_as_to_the_affection_of_passion, sorrowing_over_the_misery_of_another),
        tristari_non_competit - prop(e, god, sorrowing_over_the_misery_of_another) ],
      prop(e, god, merciful_as_to_the_affection_of_passion)).

%   Ad 1: the objection proceeds of mercy as to the affection of passion.
solutio(st(i, 21, 3), 1, distinguo(misericordia_species_tristitiae, sensus(quantum_ad_passionis_affectum), sensus(quantum_ad_effectum))).
%   Ad 2: God acts mercifully not by going against His justice, but by
%   doing something above justice, as one who gives two hundred where a
%   hundred are due; mercy is a fullness of justice.
solutio(st(i, 21, 3), 2, distinguo(misericordia_relaxatio_iustitiae, sensus(supra_iustitiam_operando), sensus(contra_iustitiam_faciendo))).

st_cite(misericordia_species_tristitiae, 'misericordia enim est species tristitiae, ut dicit Damascenus', 'mercy is a kind of sorrow, as Damascene says').
st_cite(tristitia_non_in_deo, 'sed tristitia non est in Deo; ergo nec misericordia', 'there is no sorrow in God; therefore there is no mercy in Him').
st_cite(misericordia_relaxatio_iustitiae, 'misericordia est relaxatio iustitiae', 'mercy is a relaxation of justice').
st_cite(seipsum_negare_non_potest, 'Deus non potest praetermittere id quod ad iustitiam suam pertinet; dicitur enim II ad Tim. II: si non credimus, ille fidelis permanet, seipsum negare non potest', 'God cannot remit what appertains to His justice; for it is said (2 Tim. 2:13): if we believe not, He continueth faithful: He cannot deny Himself').
st_cite(miserator_et_misericors, 'dicitur in Psalmo CX: miserator et misericors dominus', 'it is said (Ps. 110:4): He is a merciful and gracious Lord').
st_cite(repellere_miseriam, 'tristari ergo de miseria alterius non competit Deo, sed repellere miseriam alterius, hoc maxime ei competit, ut per miseriam quemcumque defectum intelligamus', 'to sorrow over the misery of others belongs not to God; but it does most properly belong to Him to dispel that misery, whatever be the defect we call by that name').
st_cite(effectus_misericordiae, 'et ex hoc sequitur quod operetur ad depellendam miseriam alterius, sicut miseriam propriam, et hic est misericordiae effectus', 'hence he endeavours to dispel the misery of this other, as if it were his; and this is the effect of mercy').
st_cite(misericors_quasi_miserum_cor, 'misericors dicitur aliquis quasi habens miserum cor, quia scilicet afficitur ex miseria alterius per tristitiam, ac si esset eius propria miseria', 'a person is said to be merciful, as being, so to speak, sorrowful at heart; being affected with sorrow at the misery of another as though it were his own').
st_cite(tristari_non_competit, 'tristari ergo de miseria alterius non competit Deo', 'to sorrow over the misery of others belongs not to God').

%   ================================================================
%   a.4  Utrum in omnibus operibus Dei sit misericordia et iustitia.

conclusio(st(i, 21, 4), prop(a, work_of_god, showing_justice)).
conclusio(st(i, 21, 4), prop(a, work_of_god, showing_mercy)).

ratio(st(i, 21, 4), obj(1),
      [ damnatio_impiorum_opus - prop(a, damnatio_impiorum, work_of_god),
        iudicium_sine_misericordia - prop(e, damnatio_impiorum, showing_mercy) ],
      prop(o, work_of_god, showing_mercy)).
ratio(st(i, 21, 4), obj(2),
      [ conversio_gentium_opus - prop(a, conversio_gentium, work_of_god),
        conversio_gentium_misericordiae - prop(e, conversio_gentium, showing_justice) ],
      prop(o, work_of_god, showing_justice)).
ratio(st(i, 21, 4), obj(3),
      [ iusti_affliguntur - prop(a, afflictio_iustorum, work_of_god),
        hoc_autem_iniustum - prop(e, afflictio_iustorum, showing_justice) ],
      prop(o, work_of_god, showing_justice)).
ratio(st(i, 21, 4), obj(4),
      [ creatio_nihil_praesupponit - prop(a, creatio, presupposing_nothing),
        iustitia_et_misericordia_praesupponunt - prop(e, presupposing_nothing, showing_justice),
        subintellecta - prop(a, creatio, work_of_god) ],
      prop(o, work_of_god, showing_justice)).
ratio(st(i, 21, 4), sed_contra,
      [ omnes_viae_domini - prop(a, work_of_god, showing_mercy) ],
      prop(a, work_of_god, showing_mercy)).
%   God can do nothing that is not befitting His wisdom and goodness,
%   and whatever He does in creatures He does in fitting order and
%   proportion, in which the ratio of justice consists.
ratio(st(i, 21, 4), respondeo(1),
      [ secundum_convenientem_ordinem - prop(a, work_of_god, done_in_fitting_order_and_proportion),
        ratio_iustitiae - prop(a, done_in_fitting_order_and_proportion, showing_justice) ],
      prop(a, work_of_god, showing_justice)).
%   The work of justice always presupposes the work of mercy: what is
%   due to a creature is due because of something prior, and, as there
%   is no going on to infinity, we come at last to what depends on the
%   goodness of the divine will alone.  So mercy appears in every work
%   of God as to its first root.
ratio(st(i, 21, 4), respondeo(2),
      [ ex_sola_bonitate - prop(a, work_of_god, rooted_first_in_the_divine_goodness_alone),
        prima_radix_misericordiae - prop(a, rooted_first_in_the_divine_goodness_alone, showing_mercy) ],
      prop(a, work_of_god, showing_mercy)).

%   Ad 1: some works are attributed to justice, some to mercy, as one or
%   the other appears more forcibly; yet in the damnation of the
%   reprobate mercy appears, not wholly remitting but somewhat
%   alleviating, in punishing short of what is deserved.
solutio(st(i, 21, 4), 1, distinguo(iudicium_sine_misericordia, sensus(misericordia_totaliter_relaxans), sensus(misericordia_aliqualiter_allevians))).
%   Ad 2: justice and mercy appear in the conversion of Jews and
%   Gentiles; some ratio of justice, the promises made to the fathers,
%   appears in the former and not in the latter.
solutio(st(i, 21, 4), 2, distinguo(conversio_gentium_misericordiae, sensus(quantum_ad_promissiones_patribus_factas), sensus(simpliciter))).
%   Ad 3: in the punishment of the just in this world justice and mercy
%   appear, as light faults are cleansed and they are raised from
%   earthly affections to God.
solutio(st(i, 21, 4), 3, distinguo(hoc_autem_iniustum, sensus(secundum_apparentiam), sensus(inquantum_levia_purgantur))).
%   Ad 4: though nothing in the nature of things is presupposed to
%   creation, something is presupposed in the knowledge of God.
solutio(st(i, 21, 4), 4, distinguo(creatio_nihil_praesupponit, sensus(in_rerum_natura), sensus(in_dei_cognitione))).

st_cite(damnatio_impiorum_opus, 'quaedam enim opera Dei attribuuntur misericordiae, ut iustificatio impii, quaedam vero iustitiae, ut damnatio impiorum', 'some works of God are attributed to mercy, as the justification of the ungodly; and others to justice, as the damnation of the wicked').
st_cite(iudicium_sine_misericordia, 'dicitur Iac. II: iudicium sine misericordia fiet ei qui non fecerit misericordiam', 'it is said (Jas. 2:13): judgment without mercy to him that hath not done mercy').
st_cite(conversio_gentium_opus, 'apostolus, ad Rom. XV, conversionem autem gentium misericordiae attribuit', 'the Apostle (Rom. 15:8,9) attributes the conversion of the Gentiles to mercy').
st_cite(conversio_gentium_misericordiae, 'conversionem Iudaeorum attribuit iustitiae et veritati; conversionem autem gentium, misericordiae; ergo non in quolibet opere Dei est iustitia et misericordia', 'he attributes the conversion of the Jews to justice and truth, but that of the Gentiles to mercy; therefore not in every work of God are justice and mercy').
st_cite(iusti_affliguntur, 'multi iusti in hoc mundo affliguntur', 'many just persons are afflicted in this world').
st_cite(hoc_autem_iniustum, 'hoc autem est iniustum; non ergo in omni opere Dei est iustitia et misericordia', 'which is unjust; therefore not in every work of God are justice and mercy').
st_cite(creatio_nihil_praesupponit, 'sed creatio nihil praesupponit; ergo in creatione neque misericordia est, neque iustitia', 'but creation presupposes nothing; therefore neither mercy nor justice belongs to creation').
st_cite(iustitia_et_misericordia_praesupponunt, 'iustitiae est reddere debitum, misericordiae autem sublevare miseriam, et sic tam iustitia quam misericordia aliquid praesupponit in suo opere', 'it is the act of justice to pay what is due, but of mercy to relieve misery; thus both justice and mercy presuppose something in their works').
st_cite(omnes_viae_domini, 'dicitur in Psalmo XXIV: omnes viae domini misericordia et veritas', 'it is said (Ps. 24:10): all the ways of the Lord are mercy and truth').
st_cite(secundum_convenientem_ordinem, 'non enim potest facere aliquid Deus, quod non sit conveniens sapientiae et bonitati ipsius; similiter etiam quidquid in rebus creatis facit, secundum convenientem ordinem et proportionem facit', 'God can do nothing that is not in accord with His wisdom and goodness; and so, whatever is done by Him in created things, is done according to proper order and proportion').
st_cite(ratio_iustitiae, 'in quo consistit ratio iustitiae; et sic oportet in omni opere Dei esse iustitiam', 'wherein consists the idea of justice; thus justice must exist in all God\'s works').
st_cite(ex_sola_bonitate, 'cum non sit procedere in infinitum, oportet devenire ad aliquid quod ex sola bonitate divinae voluntatis dependeat, quae est ultimus finis', 'since we cannot go on to infinity, we must come to something that depends only on the goodness of the divine will, which is the ultimate end').
st_cite(prima_radix_misericordiae, 'opus autem divinae iustitiae semper praesupponit opus misericordiae, et in eo fundatur; et sic in quolibet opere Dei apparet misericordia, quantum ad primam radicem eius', 'the work of divine justice always presupposes the work of mercy, and is based upon it; and so in every work of God, viewed at its primary source, there appears mercy').
