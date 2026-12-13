/*  metaphysics/data/texts_la.pl -- Latin passages the metaphysics is
    encoded from.

    St Thomas: the Summa Theologiae from the isidore.co Latin-English
    pages (sources/aquinas/summa/), De Principiis Naturae from
    sources/aquinas/DePrincNaturae.htm.  Each passage is the sentence or
    sentences that ground a rule, quoted whole.

    Hugon: Cursus Philosophiae Thomisticae, Metaphysica (sources/ocr/
    hugon/4-6-metaphysica.ia-HugonIVVI.txt), OCR slips corrected; pages
    are the running heads of that edition.  His thirteen effata on act
    and potency are in principles.pl.

    about(Passage, Concept) links each passage to what it grounds,
    usually a thesis.
*/

:- encoding(utf8).

:- discontiguous text/3, source/3, about/2.

%   ---------------------------------------------------------------- St Thomas

text(aquinas_act_divides_being, la,
     "cum potentia et actus dividant ens et quodlibet genus entis, oportet quod ad idem genus referatur potentia et actus.").
source(aquinas_act_divides_being, la, aquinas(summa_theologiae, part(1), q(77), a(1))).
about(aquinas_act_divides_being, thesis(1)).
about(aquinas_act_divides_being, act).
about(aquinas_act_divides_being, potency).

text(aquinas_form_contracted, la,
     "Forma autem non perficitur per materiam, sed magis per eam eius amplitudo contrahitur, unde infinitum secundum quod se tenet ex parte formae non determinatae per materiam, habet rationem perfecti. Illud autem quod est maxime formale omnium, est ipsum esse, ut ex superioribus patet. Cum igitur esse divinum non sit esse receptum in aliquo, sed ipse sit suum esse subsistens, ut supra ostensum est; manifestum est quod ipse Deus sit infinitus et perfectus.").
source(aquinas_form_contracted, la, aquinas(summa_theologiae, part(1), q(7), a(1))).
about(aquinas_form_contracted, thesis(2)).
about(aquinas_form_contracted, act).
about(aquinas_form_contracted, potency).
about(aquinas_form_contracted, infinite).

text(aquinas_subsistent_esse_one, la,
     "Ostensum est autem supra, cum de divina simplicitate ageretur, quod Deus est ipsum esse per se subsistens. Et iterum ostensum est quod esse subsistens non potest esse nisi unum, sicut si albedo esset subsistens, non posset esse nisi una, cum albedines multiplicentur secundum recipientia. Relinquitur ergo quod omnia alia a Deo non sint suum esse, sed participant esse.").
source(aquinas_subsistent_esse_one, la, aquinas(summa_theologiae, part(1), q(44), a(1))).
about(aquinas_subsistent_esse_one, thesis(3)).
about(aquinas_subsistent_esse_one, ipsum_esse_subsistens).
about(aquinas_subsistent_esse_one, unique).

text(aquinas_essence_is_esse, la,
     "Secundo, quia esse est actualitas omnis formae vel naturae, non enim bonitas vel humanitas significatur in actu, nisi prout significamus eam esse. Oportet igitur quod ipsum esse comparetur ad essentiam quae est aliud ab ipso, sicut actus ad potentiam. Cum igitur in Deo nihil sit potentiale, ut ostensum est supra, sequitur quod non sit aliud in eo essentia quam suum esse. Sua igitur essentia est suum esse.").
source(aquinas_essence_is_esse, la, aquinas(summa_theologiae, part(1), q(3), a(4))).
about(aquinas_essence_is_esse, thesis(3)).
about(aquinas_essence_is_esse, thesis(23)).
about(aquinas_essence_is_esse, essence).
about(aquinas_essence_is_esse, esse).

text(aquinas_analogy_one_to_another, la,
     "Dicendum est igitur quod huiusmodi nomina dicuntur de Deo et creaturis secundum analogiam, idest proportionem. Quod quidem dupliciter contingit in nominibus, vel quia multa habent proportionem ad unum, sicut sanum dicitur de medicina et urina, inquantum utrumque habet ordinem et proportionem ad sanitatem animalis, cuius hoc quidem signum est, illud vero causa; vel ex eo quod unum habet proportionem ad alterum, sicut sanum dicitur de medicina et animali, inquantum medicina est causa sanitatis quae est in animali. Et hoc modo aliqua dicuntur de Deo et creaturis analogice, et non aequivoce pure, neque univoce.").
source(aquinas_analogy_one_to_another, la, aquinas(summa_theologiae, part(1), q(13), a(5))).
about(aquinas_analogy_one_to_another, thesis(4)).
about(aquinas_analogy_one_to_another, proportion).

text(aquinas_not_equivocal, la,
     "Sed nec etiam pure aequivoce, ut aliqui dixerunt. Quia secundum hoc, ex creaturis nihil posset cognosci de Deo, nec demonstrari; sed semper incideret fallacia aequivocationis.").
source(aquinas_not_equivocal, la, aquinas(summa_theologiae, part(1), q(13), a(5))).
about(aquinas_not_equivocal, thesis(4)).
about(aquinas_not_equivocal, equivocal).

text(aquinas_subject_accident, la,
     "Primo quidem, quia subiectum comparatur ad accidens, sicut potentia ad actum, subiectum enim secundum accidens est aliquo modo in actu.").
source(aquinas_subject_accident, la, aquinas(summa_theologiae, part(1), q(3), a(6))).
about(aquinas_subject_accident, thesis(5)).
about(aquinas_subject_accident, accidents).
about(aquinas_subject_accident, substance).

text(aquinas_relation_real, la,
     "Ea vero quae dicuntur ad aliquid, significant secundum propriam rationem solum respectum ad aliud. Qui quidem respectus aliquando est in ipsa natura rerum; utpote quando aliquae res secundum suam naturam ad invicem ordinatae sunt, et invicem inclinationem habent. Et huiusmodi relationes oportet esse reales. Sicut in corpore gravi est inclinatio et ordo ad locum medium, unde respectus quidam est in ipso gravi respectu loci medii. Et similiter est de aliis huiusmodi. Aliquando vero respectus significatus per ea quae dicuntur ad aliquid, est tantum in ipsa apprehensione rationis conferentis unum alteri, et tunc est relatio rationis tantum; sicut cum comparat ratio hominem animali, ut speciem ad genus.").
source(aquinas_relation_real, la, aquinas(summa_theologiae, part(1), q(28), a(1))).
about(aquinas_relation_real, thesis(6)).
about(aquinas_relation_real, relation).
about(aquinas_relation_real, relation_kind(real)).
about(aquinas_relation_real, relation_kind(of_reason)).

text(aquinas_angel_act_potency, la,
     "Ad tertium dicendum quod, licet in Angelo non sit compositio formae et materiae, est tamen in eo actus et potentia. Quod quidem manifestum potest esse ex consideratione rerum materialium, in quibus invenitur duplex compositio. Prima quidem formae et materiae, ex quibus constituitur natura aliqua. Natura autem sic composita non est suum esse, sed esse est actus eius. Unde ipsa natura comparatur ad suum esse sicut potentia ad actum. Subtracta ergo materia, et posito quod ipsa forma subsistat non in materia, adhuc remanet comparatio formae ad ipsum esse ut potentiae ad actum. Et talis compositio intelligenda est in Angelis. Et hoc est quod a quibusdam dicitur, quod Angelus est compositus ex quo est et quod est, vel ex esse et quod est, ut Boetius dicit, nam quod est est ipsa forma subsistens; ipsum autem esse est quo substantia est, sicut cursus est quo currens currit. Sed in Deo non est aliud esse et quod est, ut supra ostensum est. Unde solus Deus est actus purus.").
source(aquinas_angel_act_potency, la, aquinas(summa_theologiae, part(1), q(50), a(2), ad(3))).
about(aquinas_angel_act_potency, thesis(7)).
about(aquinas_angel_act_potency, thesis(3)).
about(aquinas_angel_act_potency, angel).
about(aquinas_angel_act_potency, pure_act).

text(aquinas_concreated, la,
     "Illi enim proprie convenit esse, quod habet esse; et hoc est subsistens in suo esse. Formae autem et accidentia, et alia huiusmodi, non dicuntur entia quasi ipsa sint, sed quia eis aliquid est; ut albedo ea ratione dicitur ens, quia ea subiectum est album. Unde, secundum philosophum, accidens magis proprie dicitur entis quam ens. Sicut igitur accidentia et formae, et huiusmodi, quae non subsistunt, magis sunt coexistentia quam entia; ita magis debent dici concreata quam creata. Proprie vero creata sunt subsistentia.").
source(aquinas_concreated, la, aquinas(summa_theologiae, part(1), q(45), a(4))).
about(aquinas_concreated, thesis(9)).
about(aquinas_concreated, prime_matter).

text(aquinas_quantity_first_disposition, la,
     "Secundo, quia prima dispositio materiae est quantitas dimensiva, unde et Plato posuit primas differentias materiae magnum et parvum. Et quia primum subiectum est materia, consequens est quod omnia alia accidentia referantur ad subiectum mediante quantitate dimensiva").
source(aquinas_quantity_first_disposition, la, aquinas(summa_theologiae, part(3), q(77), a(2))).
about(aquinas_quantity_first_disposition, thesis(10)).
about(aquinas_quantity_first_disposition, quantity).

text(aquinas_angels_not_conspecific, la,
     "Ea enim quae conveniunt specie et differunt numero, conveniunt in forma, et distinguuntur materialiter. Si ergo Angeli non sunt compositi ex materia et forma, ut dictum est supra, sequitur quod impossibile sit esse duos Angelos unius speciei. Sicut etiam impossibile esset dicere quod essent plures albedines separatae, aut plures humanitates;").
source(aquinas_angels_not_conspecific, la, aquinas(summa_theologiae, part(1), q(50), a(4))).
about(aquinas_angels_not_conspecific, thesis(11)).
about(aquinas_angels_not_conspecific, angel).

text(aquinas_modes_of_place, la,
     "Nam corpus est in loco circumscriptive, quia commensuratur loco. Angelus autem non circumscriptive, cum non commensuretur loco, sed definitive, quia ita est in uno loco, quod non in alio. Deus autem neque circumscriptive neque definitive, quia est ubique.").
source(aquinas_modes_of_place, la, aquinas(summa_theologiae, part(1), q(52), a(2))).
about(aquinas_modes_of_place, thesis(12)).
about(aquinas_modes_of_place, quantity).

text(aquinas_living_move_themselves, la,
     "Ex quo patet quod illa proprie sunt viventia, quae seipsa secundum aliquam speciem motus movent").
source(aquinas_living_move_themselves, la, aquinas(summa_theologiae, part(1), q(18), a(1))).
about(aquinas_living_move_themselves, thesis(13)).
about(aquinas_living_move_themselves, organic).

text(aquinas_brute_souls_not_subsistent, la,
     "Sed Aristoteles posuit quod solum intelligere, inter opera animae, sine organo corporeo exercetur. Sentire vero, et consequentes operationes animae sensitivae, manifeste accidunt cum aliqua corporis immutatione; sicut in videndo immutatur pupilla per speciem coloris; et idem apparet in aliis. Et sic manifestum est quod anima sensitiva non habet aliquam operationem propriam per seipsam, sed omnis operatio sensitivae animae est coniuncti. Ex quo relinquitur quod, cum animae brutorum animalium per se non operentur, non sint subsistentes, similiter enim unumquodque habet esse et operationem.").
source(aquinas_brute_souls_not_subsistent, la, aquinas(summa_theologiae, part(1), q(75), a(3))).
about(aquinas_brute_souls_not_subsistent, thesis(14)).
about(aquinas_brute_souls_not_subsistent, sensitive_soul).
about(aquinas_brute_souls_not_subsistent, vegetative_soul).

text(aquinas_soul_subsistent, la,
     "Respondeo dicendum quod necesse est dicere id quod est principium intellectualis operationis, quod dicimus animam hominis, esse quoddam principium incorporeum et subsistens.").
source(aquinas_soul_subsistent, la, aquinas(summa_theologiae, part(1), q(75), a(2))).
about(aquinas_soul_subsistent, thesis(15)).
about(aquinas_soul_subsistent, rational_soul).
about(aquinas_soul_subsistent, intellection).

text(aquinas_soul_incorruptible, la,
     "Ostensum est autem supra quod animae brutorum non sunt per se subsistentes, sed sola anima humana. Unde animae brutorum corrumpuntur, corruptis corporibus, anima autem humana non posset corrumpi, nisi per se corrumperetur.").
source(aquinas_soul_incorruptible, la, aquinas(summa_theologiae, part(1), q(75), a(6))).
about(aquinas_soul_incorruptible, thesis(15)).
about(aquinas_soul_incorruptible, thesis(14)).
about(aquinas_soul_incorruptible, rational_soul).
about(aquinas_soul_incorruptible, incorruptible).

text(aquinas_soul_created, la,
     "Anima autem rationalis est forma subsistens, ut supra habitum est. Unde sibi proprie competit esse et fieri.").
source(aquinas_soul_created, la, aquinas(summa_theologiae, part(1), q(90), a(2))).
about(aquinas_soul_created, thesis(15)).
about(aquinas_soul_created, creation).

text(aquinas_one_substantial_form, la,
     "Unde dicendum est quod nulla alia forma substantialis est in homine, nisi sola anima intellectiva; et quod ipsa, sicut virtute continet animam sensitivam et nutritivam, ita virtute continet omnes inferiores formas, et facit ipsa sola quidquid imperfectiores formae in aliis faciunt.").
source(aquinas_one_substantial_form, la, aquinas(summa_theologiae, part(1), q(76), a(4))).
about(aquinas_one_substantial_form, thesis(16)).
about(aquinas_one_substantial_form, rational_soul).

text(aquinas_subject_of_powers, la,
     "Manifestum est autem ex supra dictis quod quaedam operationes sunt animae, quae exercentur sine organo corporali, ut intelligere et velle. Unde potentiae quae sunt harum operationum principia, sunt in anima sicut in subiecto. Quaedam vero operationes sunt animae, quae exercentur per organa corporalia; sicut visio per oculum, et auditus per aurem. Et simile est de omnibus aliis operationibus nutritivae et sensitivae partis. Et ideo potentiae quae sunt talium operationum principia, sunt in coniuncto sicut in subiecto, et non in anima sola.").
source(aquinas_subject_of_powers, la, aquinas(summa_theologiae, part(1), q(77), a(5))).
about(aquinas_subject_of_powers, thesis(17)).
about(aquinas_subject_of_powers, intellect).
about(aquinas_subject_of_powers, sense).
about(aquinas_subject_of_powers, inorganic).
about(aquinas_subject_of_powers, organic).

text(aquinas_immateriality_knowledge, la,
     "Coarctatio autem formae est per materiam. Unde et supra diximus quod formae, secundum quod sunt magis immateriales, secundum hoc magis accedunt ad quandam infinitatem. Patet igitur quod immaterialitas alicuius rei est ratio quod sit cognoscitiva; et secundum modum immaterialitatis est modus cognitionis.").
source(aquinas_immateriality_knowledge, la, aquinas(summa_theologiae, part(1), q(14), a(1))).
about(aquinas_immateriality_knowledge, thesis(18)).
about(aquinas_immateriality_knowledge, intellection).

text(aquinas_agent_intellect, la,
     "Nihil autem reducitur de potentia in actum, nisi per aliquod ens actu, sicut sensus fit in actu per sensibile in actu. Oportebat igitur ponere aliquam virtutem ex parte intellectus, quae faceret intelligibilia in actu, per abstractionem specierum a conditionibus materialibus. Et haec est necessitas ponendi intellectum agentem.").
source(aquinas_agent_intellect, la, aquinas(summa_theologiae, part(1), q(79), a(3))).
about(aquinas_agent_intellect, thesis(19)).
about(aquinas_agent_intellect, agent_intellect).

text(aquinas_singular_indirectly, la,
     "Cuius ratio est, quia principium singularitatis in rebus materialibus est materia individualis, intellectus autem noster, sicut supra dictum est, intelligit abstrahendo speciem intelligibilem ab huiusmodi materia. Quod autem a materia individuali abstrahitur, est universale. Unde intellectus noster directe non est cognoscitivus nisi universalium. Indirecte autem, et quasi per quandam reflexionem, potest cognoscere singulare, quia, sicut supra dictum est, etiam postquam species intelligibiles abstraxit, non potest secundum eas actu intelligere nisi convertendo se ad phantasmata, in quibus species intelligibiles intelligit, ut dicitur in III de anima. Sic igitur ipsum universale per speciem intelligibilem directe intelligit; indirecte autem singularia, quorum sunt phantasmata. Et hoc modo format hanc propositionem, Socrates est homo.").
source(aquinas_singular_indirectly, la, aquinas(summa_theologiae, part(1), q(86), a(1))).
about(aquinas_singular_indirectly, thesis(20)).
about(aquinas_singular_indirectly, intellect).
about(aquinas_singular_indirectly, sense).

text(aquinas_will_last_end, la,
     "sicut intellectus naturaliter et ex necessitate inhaeret primis principiis, ita voluntas ultimo fini").
source(aquinas_will_last_end, la, aquinas(summa_theologiae, part(1), q(82), a(2))).
about(aquinas_will_last_end, thesis(21)).
about(aquinas_will_last_end, will).

text(aquinas_intellect_moves_will, la,
     "Respondeo dicendum quod aliquid dicitur movere dupliciter. Uno modo, per modum finis; sicut dicitur quod finis movet efficientem. Et hoc modo intellectus movet voluntatem, quia bonum intellectum est obiectum voluntatis, et movet ipsam ut finis. Alio modo dicitur aliquid movere per modum agentis; sicut alterans movet alteratum, et impellens movet impulsum. Et hoc modo voluntas movet intellectum, et omnes animae vires;").
source(aquinas_intellect_moves_will, la, aquinas(summa_theologiae, part(1), q(82), a(4))).
about(aquinas_intellect_moves_will, thesis(21)).
about(aquinas_intellect_moves_will, will).
about(aquinas_intellect_moves_will, intellect).

text(aquinas_demonstration_quia, la,
     "Ex quolibet autem effectu potest demonstrari propriam causam eius esse (si tamen eius effectus sint magis noti quoad nos), quia, cum effectus dependeant a causa, posito effectu necesse est causam praeexistere. Unde Deum esse, secundum quod non est per se notum quoad nos, demonstrabile est per effectus nobis notos.").
source(aquinas_demonstration_quia, la, aquinas(summa_theologiae, part(1), q(2), a(2))).
about(aquinas_demonstration_quia, thesis(22)).
about(aquinas_demonstration_quia, god).

text(aquinas_first_way, la,
     "Prima autem et manifestior via est, quae sumitur ex parte motus. Certum est enim, et sensu constat, aliqua moveri in hoc mundo. Omne autem quod movetur, ab alio movetur. Nihil enim movetur, nisi secundum quod est in potentia ad illud ad quod movetur, movet autem aliquid secundum quod est actu. Movere enim nihil aliud est quam educere aliquid de potentia in actum, de potentia autem non potest aliquid reduci in actum, nisi per aliquod ens in actu, sicut calidum in actu, ut ignis, facit lignum, quod est calidum in potentia, esse actu calidum, et per hoc movet et alterat ipsum. Non autem est possibile ut idem sit simul in actu et potentia secundum idem, sed solum secundum diversa, quod enim est calidum in actu, non potest simul esse calidum in potentia, sed est simul frigidum in potentia. Impossibile est ergo quod, secundum idem et eodem modo, aliquid sit movens et motum, vel quod moveat seipsum. Omne ergo quod movetur, oportet ab alio moveri. Si ergo id a quo movetur, moveatur, oportet et ipsum ab alio moveri et illud ab alio. Hic autem non est procedere in infinitum, quia sic non esset aliquod primum movens; et per consequens nec aliquod aliud movens, quia moventia secunda non movent nisi per hoc quod sunt mota a primo movente, sicut baculus non movet nisi per hoc quod est motus a manu. Ergo necesse est devenire ad aliquod primum movens, quod a nullo movetur, et hoc omnes intelligunt Deum.").
source(aquinas_first_way, la, aquinas(summa_theologiae, part(1), q(2), a(3))).
about(aquinas_first_way, thesis(22)).
about(aquinas_first_way, way(1)).

text(aquinas_qui_est, la,
     "Primo quidem, propter sui significationem. Non enim significat formam aliquam, sed ipsum esse. Unde, cum esse Dei sit ipsa eius essentia, et hoc nulli alii conveniat, ut supra ostensum est, manifestum est quod inter alia nomina hoc maxime proprie nominat Deum, unumquodque enim denominatur a sua forma.").
source(aquinas_qui_est, la, aquinas(summa_theologiae, part(1), q(13), a(11))).
about(aquinas_qui_est, thesis(23)).
about(aquinas_qui_est, ipsum_esse_subsistens).

text(aquinas_create_proper_to_god, la,
     "Respondeo dicendum quod satis apparet in primo aspectu, secundum praemissa, quod creare non potest esse propria actio nisi solius Dei. Oportet enim universaliores effectus in universaliores et priores causas reducere. Inter omnes autem effectus, universalissimum est ipsum esse. Unde oportet quod sit proprius effectus primae et universalissimae causae, quae est Deus. Unde etiam dicitur libro de causis, quod neque intelligentia vel anima nobilis dat esse, nisi inquantum operatur operatione divina. Producere autem esse absolute, non inquantum est hoc vel tale, pertinet ad rationem creationis. Unde manifestum est quod creatio est propria actio ipsius Dei.").
source(aquinas_create_proper_to_god, la, aquinas(summa_theologiae, part(1), q(45), a(5))).
about(aquinas_create_proper_to_god, thesis(24)).
about(aquinas_create_proper_to_god, creation).

text(aquinas_matter_has_esse_from_form, la,
     "Et secundum hoc differt materia a subiecto: quia subiectum est quod non habet esse ex eo quod advenit, sed per se habet esse completum, sicut homo non habet esse ab albedine. Sed materia habet esse ex eo quod ei advenit, quia de se habet esse incompletum. Unde, simpliciter loquendo, forma dat esse materiae, sed subiectum accidenti, licet aliquando unum sumatur pro altero scilicet materia pro subiecto, et e converso.").
source(aquinas_matter_has_esse_from_form, la, aquinas(de_principiis_naturae, c(1), n(4))).
about(aquinas_matter_has_esse_from_form, thesis(8)).
about(aquinas_matter_has_esse_from_form, thesis(9)).
about(aquinas_matter_has_esse_from_form, prime_matter).

text(aquinas_neither_generated, la,
     "Et sciendum quod materia prima, et etiam forma, non generatur neque corrumpitur, quia omnis generatio est ad aliquid ex aliquo. Id autem ex quo est generatio, est materia; id ad quod est forma. Si igitur materia vel forma generaretur, materiae esset materia, et formae forma, in infinitum. Unde generatio non est nisi compositi, proprie loquendo.").
source(aquinas_neither_generated, la, aquinas(de_principiis_naturae, c(2), n(15))).
about(aquinas_neither_generated, thesis(9)).
about(aquinas_neither_generated, prime_matter).

%   ---------------------------------------------------------------- Hugon

text(hugon_pure_act, la,
     "Si autem aliquis actus nec sit in potentia receptus nec possit ulteriorem actum recipere, tunc erit irreceptus et irreceptivus. Porro hujusmodi actus est necessario perfectissimus et infinitus. ... Quocirca actus irreceptus et irreceptivus est pure actus, pure perfectio, unde dicitur actus purus. ... Actus autem irreceptus et irreceptivus existit vi sui, est ens a se, seu est ipse Deus.").
source(hugon_pure_act, la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), pages(279, 280))).
about(hugon_pure_act, thesis(1)).
about(hugon_pure_act, pure_act).

text(hugon_angelic_form, la,
     "Actus autem qui non recipitur in aliquo subjecto, sed ulteriorem actum recipit, potest dici infinitus secundum quid, non tamen absolute. Sic forma angelica non recipitur in aliqua materia; ex qua parte nihil habet quod ipsam coarctet ac limitet. Colligit in se totam amplitudinem perfectionis quae est in ordine essentiae totamque illius speciei plenitudinem. Attamen non est sua ultima actualitas, cum sit receptiva sui ultimi actus, nempe existentiae; ex qua parte fit potentia, ideoque imperfecta ac finita.").
source(hugon_angelic_form, la, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), pages(279, 280))).
about(hugon_angelic_form, thesis(2)).
about(hugon_angelic_form, thesis(7)).
about(hugon_angelic_form, angelic_form).
about(hugon_angelic_form, infinite).

text(hugon_real_distinction, la,
     "Nulla existentia creata est actus purus. At, si existentia ab essentia actuali non distinguitur, erit actus purus. Ergo omnis existentia creata ab essentia actuali discriminatur. Prob. minor: Actus irreceptus et irreceptivus est actus purus. Sed, si existentia est indistincta ab essentia actuali, erit actus irreceptus et irreceptivus. Ergo erit actus purus.").
source(hugon_real_distinction, la, hugon(metaphysica, loc(ontologia, tr(1), q(3), a(3)), page(309))).
about(hugon_real_distinction, thesis(3)).
about(hugon_real_distinction, essence).
about(hugon_real_distinction, esse).

text(hugon_grades_of_composition, la,
     "In supremo enim vertice stat Deus, in quo nulla prorsus concipitur compositio realis; in proximo gradu, post Deum, adsunt substantiae spirituales, in quibus invenitur compositio realis ex essentia et esse. In infimo tandem gradu conspiciuntur substantiae corporales, in quibus, praeter compositionem realem ex essentia et esse, reperitur compositio realis ex materia et forma. Hinc principium causalitatis optime vindicatur: omne in quo esse est praeter essentiam requirit causam a qua esse accipiat.").
source(hugon_grades_of_composition, la, hugon(metaphysica, loc(ontologia, tr(1), q(3), a(3)), page(310))).
about(hugon_grades_of_composition, thesis(3)).
about(hugon_grades_of_composition, thesis(7)).
about(hugon_grades_of_composition, thesis(8)).
about(hugon_grades_of_composition, thesis(18)).

text(hugon_accidental_esse, la,
     "In quocumque esse accidentale conjungitur esse substantiali necesse est esse distingui realiter ab essentia. Atqui in omni ente creato esse accidentale conjungitur esse substantiali: sic in homine esse albi, esse sapientis, etc., conjungitur esse substantiali hominis. Ergo in omni ente creato necesse est esse ab essentia distingui. ... Ut ergo fiat conjunctio esse accidentalis cum esse substantiali, nulla alia remanet hypothesis nisi ut recipiatur utrumque in aliquo subjecto, quod erit essentia.").
source(hugon_accidental_esse, la, hugon(metaphysica, loc(ontologia, tr(1), q(3), a(3)), pages(310, 311))).
about(hugon_accidental_esse, thesis(5)).
about(hugon_accidental_esse, accidents).
about(hugon_accidental_esse, essence).

text(hugon_analogy_of_being, la,
     "Analogia inter Deum et creaturas, substantiam et accidens, non est analogia plurium ad tertium, sed unius ad alterum. ... Analogia entis inter Deum et creaturas, substantiam et accidens, est analogia proportionalitatis; est etiam proportionis, non formaliter, sed virtualiter. Prob. Ia pars. Habetur analogia proportionalitatis cum ratio nomine significata invenitur intrinsece et vere in utroque analogato. Atqui ratio significata nomine entis invenitur intrinsece in Deo et creaturis, in substantia et accidente.").
source(hugon_analogy_of_being, la, hugon(metaphysica, loc(ontologia, tr(1), q(1), a(2)), pages(258, 259))).
about(hugon_analogy_of_being, thesis(4)).
about(hugon_analogy_of_being, proper_proportionality).
about(hugon_analogy_of_being, proportion).

