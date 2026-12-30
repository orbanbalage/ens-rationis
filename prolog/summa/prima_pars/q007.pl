/*  summa/prima_pars/q007.pl -- I q.7, De infinitate Dei: the arguments
    of the four articles.

    "Infinitum dicitur aliquid ex eo quod non est finitum.  Finitur
    autem quodammodo et materia per formam, et forma per materiam"
    (a.1).  The infinite of the form not limited by matter is perfect;
    the infinite of matter, and of quantity which follows matter, is
    imperfect.  The term `infinite` is the divine attribute of the
    metaphysics (metaphysics/theodicy.pl), here infinite simply; a.2
    adds infinite secundum quid, which the 24 Theses give to the angels.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, st_cite/3.

%   ================================================================
%   a.1  Utrum Deus sit infinitus.

conclusio(st(i, 7, 1), prop(a, god, infinite)).

ratio(st(i, 7, 1), obj(1),
      [ infinitum_imperfectum - prop(e, infinite, perfect),
        supra(st(i, 4, 1)) - prop(a, god, perfect) ],
      prop(e, god, infinite)).
ratio(st(i, 7, 1), obj(2),
      [ finitum_quantitati - prop(a, infinite, having_quantity),
        ex(st(i, 3, 1)) - prop(e, god, having_quantity) ],
      prop(e, god, infinite)).
ratio(st(i, 7, 1), obj(3),
      [ hoc_non_aliud - prop(e, this_and_not_another, infinite),
        deus_est_hoc - prop(a, god, this_and_not_another) ],
      prop(e, god, infinite)).
ratio(st(i, 7, 1), sed_contra,
      [ damascenus_infinitus - prop(a, god, infinite) ],
      prop(a, god, infinite)).
%   Form is limited by matter; esse is the most formal of all; the
%   divine esse is not received in anything but is subsistent esse
%   itself.  So God is infinite and perfect.
ratio(st(i, 7, 1), respondeo,
      [ supra(st(i, 3, 4)) - prop(a, god, subsistent_esse),
        non_receptum - prop(a, subsistent_esse, not_received_in_anything),
        forma_non_determinata - prop(a, not_received_in_anything, infinite) ],
      prop(a, god, infinite)).

%   Ad 1 ("per hoc patet"): the infinite on the part of matter is
%   imperfect; on the part of the form, perfect.
solutio(st(i, 7, 1), 1, distinguo(infinitum_imperfectum, sensus(infinitum_ex_parte_materiae), sensus(infinitum_ex_parte_formae))).
%   Ad 2: the term of quantity is as its form; so the infinite of
%   quantity is on the part of matter, and is not attributed to God.
solutio(st(i, 7, 1), 2, distinguo(finitum_quantitati, sensus(infinitum_ex_parte_materiae), sensus(infinitum_ex_parte_formae))).
%   Ad 3: by the very fact that His esse is subsistent and not received,
%   He is distinguished from all others, as subsistent whiteness would
%   differ from every whiteness in a subject.
solutio(st(i, 7, 1), 3, distinguo(hoc_non_aliud, sensus(distinctum_per_receptionem), sensus(distinctum_per_non_receptionem))).

st_cite(infinitum_imperfectum, 'omne infinitum est imperfectum, quia habet rationem partis et materiae (III Physic.)',
        'everything infinite is imperfect, as having the aspect of parts and matter (Phys. iii)').
st_cite(finitum_quantitati, 'finitum et infinitum conveniunt quantitati (I Physic.)',
        'finite and infinite belong to quantity (Phys. i)').
st_cite(hoc_non_aliud, 'quod ita est hoc quod non est aliud, est finitum secundum substantiam',
        'what is this and not another is finite in substance').
st_cite(deus_est_hoc, 'Deus est hoc, et non est aliud, non enim est lapis nec lignum',
        'God is this and not another, for He is not a stone or wood').
st_cite(damascenus_infinitus, 'Damascenus: Deus est infinitus et aeternus et incircumscriptibilis',
        'Damascene: God is infinite and eternal and boundless').
st_cite(non_receptum, 'esse divinum non est esse receptum in aliquo, sed ipse est suum esse subsistens',
        'the divine being is not a being received in anything, but He is His own subsistent being').
st_cite(forma_non_determinata, 'infinitum ex parte formae non determinatae per materiam habet rationem perfecti; esse est maxime formale omnium',
        'the infinite on the part of the form not determined by matter has the nature of something perfect; being is the most formal of all things').

%   ================================================================
%   a.2  Utrum aliquid aliud quam Deus possit esse infinitum per
%        essentiam.

conclusio(st(i, 7, 2), prop(e, creature, infinite)).
conclusio(st(i, 7, 2), prop(i, creature, infinite_secundum_quid)).

ratio(st(i, 7, 2), obj(1),
      [ supra(st(i, 7, 1)) - prop(a, god, infinite),
        virtus_proportionatur - if(prop(a, god, infinite), prop(i, creature, infinite)) ],
      prop(i, creature, infinite)).
ratio(st(i, 7, 2), obj(2),
      [ virtus_infinita - prop(a, having_infinite_power, infinite),
        intellectus_universale - prop(a, created_intellectual_substance, having_infinite_power),
        subintellecta - prop(a, created_intellectual_substance, creature) ],
      prop(a, created_intellectual_substance, infinite)).
ratio(st(i, 7, 2), obj(3),
      [ materia_aliud_a_deo - prop(a, prime_matter, creature),
        materia_infinita - prop(a, prime_matter, infinite) ],
      prop(i, creature, infinite)).
ratio(st(i, 7, 2), sed_contra,
      [ ex_principio - prop(e, from_a_principle, infinite),
        omne_ex_deo - prop(a, creature, from_a_principle) ],
      prop(e, creature, infinite)).
%   What is besides God can be infinite relatively, not absolutely:
%   forms in matter are absolutely finite; created subsisting forms are
%   relatively infinite, not limited by matter, but their esse is
%   received and contracted to a determinate nature.
ratio(st(i, 7, 2), respondeo,
      [ esse_receptum - prop(a, creature, having_received_esse),
        esse_contractum - prop(e, having_received_esse, infinite),
        formae_subsistentes - prop(a, angel, infinite_secundum_quid),
        subintellecta - prop(a, angel, creature) ],
      prop(e, creature, infinite)).
%   Ad 1: it is against the notion of a made thing that its essence be
%   its esse; so it is against its notion to be absolutely infinite.
ratio(st(i, 7, 2), ad(1),
      [ contra_rationem_facti - prop(e, made, infinite),
        subintellecta - prop(a, creature, made) ],
      prop(e, creature, infinite)).

solutio(st(i, 7, 2), 1, nego(virtus_proportionatur)).
%   Ad 2: the power of the intellect extends in a way to infinite
%   things because it is a form not in matter; it is not infinite
%   simply.
solutio(st(i, 7, 2), 2, distinguo(intellectus_universale, sensus(quodammodo), sensus(simpliciter))).
%   Ad 3: prime matter, even in its potency, is not infinite simply but
%   relatively, as its potency extends only to natural forms.
solutio(st(i, 7, 2), 3, distinguo(materia_infinita, sensus(secundum_quid), sensus(simpliciter))).

st_cite(virtus_proportionatur, 'virtus rei proportionatur essentiae; si essentia Dei est infinita, potest producere effectum infinitum',
        'the power of a thing is proportioned to its essence; if the essence of God is infinite, He can produce an infinite effect').
st_cite(virtus_infinita, 'quidquid habet virtutem infinitam, habet essentiam infinitam',
        'whatever has infinite power has an infinite essence').
st_cite(intellectus_universale, 'intellectus creatus apprehendit universale, quod se potest extendere ad infinita singularia',
        'the created intellect apprehends the universal, which can extend itself to an infinity of singulars').
st_cite(materia_aliud_a_deo, 'materia prima aliud est a Deo (q.3 a.8)', 'primary matter is something other than God (q.3 a.8)').
st_cite(materia_infinita, 'materia prima est infinita', 'primary matter is infinite').
st_cite(ex_principio, 'infinitum non potest esse ex principio aliquo (III Physic.)',
        'the infinite cannot have a beginning (Phys. iii)').
st_cite(omne_ex_deo, 'omne quod est praeter Deum, est ex Deo sicut ex primo principio',
        'everything outside God is from God as from its first principle').
st_cite(esse_receptum, 'esse formarum creatarum est receptum, et contractum ad determinatam naturam',
        'the being of created forms is received, and contracted to a determinate nature').
st_cite(esse_contractum, 'quod habet esse receptum et contractum, non est simpliciter infinitum',
        'what has its being received and contracted is not absolutely infinite').
st_cite(formae_subsistentes, 'formae creatae subsistentes, ut Angeli, sunt infinitae secundum quid',
        'created subsisting forms, as the angels, are relatively infinite').
st_cite(contra_rationem_facti, 'contra rationem facti est, quod sit simpliciter infinitum',
        'it is against the nature of a made thing to be absolutely infinite').

%   ================================================================
%   a.3  Utrum possit esse aliquid infinitum actu secundum magnitudinem.

conclusio(st(i, 7, 3), prop(e, magnitude, actually_infinite)).

ratio(st(i, 7, 3), obj(1),
      [ geometra - prop(a, line_of_the_geometer, actually_infinite),
        subintellecta - prop(a, line_of_the_geometer, magnitude) ],
      prop(i, magnitude, actually_infinite)).
ratio(st(i, 7, 3), obj(2),
      [ non_contra_rationem - prop(e, magnitude, repugnant_to_infinity),
        non_impossibile - if(prop(e, magnitude, repugnant_to_infinity), prop(i, magnitude, actually_infinite)) ],
      prop(i, magnitude, actually_infinite)).
ratio(st(i, 7, 3), obj(3),
      [ divisibilis_in_infinitum - prop(a, magnitude, divisible_to_infinity),
        contraria_circa_idem - if(prop(a, magnitude, divisible_to_infinity), prop(i, magnitude, actually_infinite)) ],
      prop(i, magnitude, actually_infinite)).
ratio(st(i, 7, 3), obj(4),
      [ tempus_et_motus - prop(e, motion_and_time, repugnant_to_infinity),
        quantitas_a_magnitudine - if(prop(e, motion_and_time, repugnant_to_infinity),
                                     prop(e, magnitude, repugnant_to_infinity)),
        non_impossibile - if(prop(e, magnitude, repugnant_to_infinity), prop(i, magnitude, actually_infinite)) ],
      prop(i, magnitude, actually_infinite)).
%   Every body has a surface, and a surface is the boundary of a finite
%   body; so every body is finite, and likewise surface and line.
ratio(st(i, 7, 3), sed_contra,
      [ omne_corpus_superficiem - prop(a, body, having_a_surface),
        superficies_terminus - prop(e, having_a_surface, actually_infinite),
        similiter_superficies_linea - if(prop(e, body, actually_infinite), prop(e, magnitude, actually_infinite)) ],
      prop(e, magnitude, actually_infinite)).
%   A natural body has a determinate substantial form, which determines
%   its accidents, quantity among them; a mathematical body is imagined
%   under some form, figure, which is finite.
ratio(st(i, 7, 3), respondeo,
      [ forma_determinata - prop(a, magnitude, having_quantity_determined_by_form),
        quantitas_determinata - prop(e, having_quantity_determined_by_form, actually_infinite) ],
      prop(e, magnitude, actually_infinite)).
%   Ad 3: by division we approach matter, by addition the whole, which
%   has the nature of form; so the infinite is not found in addition.
ratio(st(i, 7, 3), ad(3),
      [ non_in_additione - prop(e, magnitude, infinite_by_addition) ],
      prop(e, magnitude, infinite_by_addition)).
%   Ad 4: motion and time are not wholly in act, but successively;
%   magnitude is wholly in act, and the infinite of quantity is
%   repugnant to that totality.
ratio(st(i, 7, 3), ad(4),
      [ magnitudo_tota_in_actu - prop(a, magnitude, wholly_in_act),
        repugnat_totalitati - prop(a, wholly_in_act, repugnant_to_infinity) ],
      prop(a, magnitude, repugnant_to_infinity)).

%   Ad 1: the geometer needs no line actually infinite, but a finite
%   line from which he can take as much as he needs, and calls it
%   infinite.
solutio(st(i, 7, 3), 1, distinguo(geometra, sensus(linea_a_qua_subtrahi_potest), sensus(infinita_actu))).
%   Ad 2: the infinite is not against the notion of magnitude in
%   general, but against that of each of its species; and nothing can
%   be in a genus that is in no species of it.
solutio(st(i, 7, 3), 2, distinguo(non_contra_rationem, sensus(magnitudo_in_communi), sensus(quaelibet_species_magnitudinis))).
solutio(st(i, 7, 3), 3, nego(contraria_circa_idem)).
solutio(st(i, 7, 3), 4, nego(quantitas_a_magnitudine)).

st_cite(geometra, 'scientiae mathematicae utuntur infinito secundum magnitudinem: sit linea talis infinita',
        'the mathematical sciences use the infinite in magnitude: let such a line be infinite').
st_cite(non_contra_rationem, 'esse infinitum non est contra rationem magnitudinis',
        'to be infinite is not against the nature of magnitude').
st_cite(non_impossibile, 'id quod non est contra rationem alicuius, non est impossibile convenire sibi',
        'what is not against the nature of a thing is not impossible to it').
st_cite(divisibilis_in_infinitum, 'magnitudo divisibilis est in infinitum (III Physic.)',
        'magnitude is infinitely divisible (Phys. iii)').
st_cite(contraria_circa_idem, 'contraria nata sunt fieri circa idem: divisioni opponitur additio',
        'contraries are concerned about one and the same thing: addition is opposed to division').
st_cite(tempus_et_motus, 'non est contra rationem temporis et motus quod sint infinita',
        'it is not against the nature of time and motion to be infinite').
st_cite(quantitas_a_magnitudine, 'motus et tempus habent quantitatem et continuitatem a magnitudine (IV Physic.)',
        'motion and time have quantity and continuity from the magnitude over which motion passes (Phys. iv)').
st_cite(omne_corpus_superficiem, 'omne corpus superficiem habet', 'every body has a surface').
st_cite(superficies_terminus, 'superficies est terminus corporis finiti', 'a surface is the boundary of a finite body').
st_cite(similiter_superficies_linea, 'et similiter potest dici de superficie et linea', 'and the same may be said of surface and line').
st_cite(forma_determinata, 'omne corpus naturale habet formam substantialem determinatam, ad quam consequuntur accidentia, et inter alia quantitas',
        'every natural body has a determinate substantial form, upon which the accidents follow, and among them quantity').
st_cite(quantitas_determinata, 'quantitas determinata secundum magis et minus non est infinita',
        'a quantity determined in greater or smaller degree is not infinite').
st_cite(non_in_additione, 'non invenitur infinitum in additione magnitudinis', 'the infinite is not found in the addition of magnitude').
st_cite(magnitudo_tota_in_actu, 'magnitudo est tota in actu', 'magnitude is wholly in act').
st_cite(repugnat_totalitati, 'infinitum quantitatis repugnat totalitati magnitudinis',
        'the infinite of quantity is repugnant to the totality of magnitude').

%   ================================================================
%   a.4  Utrum possit esse multitudo infinita in rebus.

conclusio(st(i, 7, 4), prop(e, multitude, actually_infinite)).

ratio(st(i, 7, 4), obj(1),
      [ numerus_multiplicabilis - prop(a, multitude, infinite_in_potency),
        reduci_ad_actum - if(prop(a, multitude, infinite_in_potency), prop(i, multitude, actually_infinite)) ],
      prop(i, multitude, actually_infinite)).
ratio(st(i, 7, 4), obj(2),
      [ species_figurae - prop(a, multitude_of_figures, actually_infinite),
        subintellecta - prop(a, multitude_of_figures, multitude) ],
      prop(i, multitude, actually_infinite)).
ratio(st(i, 7, 4), obj(3),
      [ non_opposita - prop(e, multitude, opposed_to_further_addition),
        non_impediunt - if(prop(e, multitude, opposed_to_further_addition), prop(i, multitude, actually_infinite)) ],
      prop(i, multitude, actually_infinite)).
ratio(st(i, 7, 4), sed_contra,
      [ sapientia_11_21 - prop(a, multitude, under_number),
        subintellecta - prop(e, under_number, actually_infinite) ],
      prop(e, multitude, actually_infinite)).
%   Every multitude must be in some species of multitude, and the
%   species of multitude follow the species of numbers; no species of
%   number is infinite.  Every created thing falls under some definite
%   intention of the Creator.
ratio(st(i, 7, 4), respondeo,
      [ in_aliqua_specie - prop(a, multitude, in_some_species_of_number),
        nulla_species_numeri - prop(e, in_some_species_of_number, actually_infinite) ],
      prop(e, multitude, actually_infinite)).
%   Ad 1: what is in potency is reduced to act according to its mode of
%   being: the infinite of multitude successively, not all together.
ratio(st(i, 7, 4), ad(1),
      [ successive - prop(e, multitude, actually_infinite_all_at_once) ],
      prop(e, multitude, actually_infinite_all_at_once)).
%   Ad 3: to posit infinite things is opposed to every species of
%   multitude.
ratio(st(i, 7, 4), ad(3),
      [ in_aliqua_specie - prop(a, multitude, in_some_species_of_number),
        nulla_species_numeri - prop(e, in_some_species_of_number, actually_infinite) ],
      prop(e, multitude, actually_infinite)).

solutio(st(i, 7, 4), 1, nego(reduci_ad_actum)).
%   Ad 2: the species of figures have their infinity from number, and
%   are not reduced to act all together.
solutio(st(i, 7, 4), 2, distinguo(species_figurae, sensus(successive), sensus(totum_simul))).
solutio(st(i, 7, 4), 3, nego(non_impediunt)).

st_cite(numerus_multiplicabilis, 'numerus est in infinitum multiplicabilis', 'number can be multiplied to infinity').
st_cite(reduci_ad_actum, 'non est impossibile id quod est in potentia reduci ad actum',
        'it is not impossible for what is in potentiality to be reduced to act').
st_cite(species_figurae, 'cuiuslibet speciei possibile est esse aliquod individuum in actu; species figurae sunt infinitae',
        'any individual of any species can be made actual; the species of figures are infinite').
st_cite(non_opposita, 'posita aliqua multitudine, adhuc possunt fieri alia multa quae eis non opponuntur',
        'supposing a multitude, many others can still be made that are not opposed to them').
st_cite(non_impediunt, 'ea quae non opponuntur ad invicem, non impediunt se invicem',
        'things not opposed to each other do not obstruct each other').
st_cite(in_aliqua_specie, 'omnem multitudinem oportet esse in aliqua specie multitudinis; species multitudinis sunt secundum species numerorum',
        'every multitude must belong to a species of multitude; the species of multitude are according to the species of numbers').
st_cite(nulla_species_numeri, 'nulla species numeri est infinita', 'no species of number is infinite').
st_cite(successive, 'infinitum multitudinis non reducitur in actum ut sit totum simul, sed successive',
        'the infinite in multitude is not reduced to act all at once, but successively').
