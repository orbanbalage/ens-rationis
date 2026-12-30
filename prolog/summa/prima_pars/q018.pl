/*  summa/prima_pars/q018.pl -- I q.18, De vita Dei: the arguments of
    the four articles.

    "Illa proprie sunt viventia, quae seipsa secundum aliquam speciem
    motus movent" (a.1), so inanimate bodies do not live.  "Life",
    properly taken, signifies the substance to which it belongs to move
    itself: to live is the very being of living things, not an
    operation (a.2).  Life is most properly in God, whose understanding
    is His being (a.3, on q.14 a.4); and all things made by Him are in
    Him, as understood, the divine life itself (a.4, on q.15 a.2 ad 4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum omnium naturalium rerum sit vivere.

conclusio(st(i, 18, 1), prop(a, living, moving_itself)).
conclusio(st(i, 18, 1), prop(e, inanimate_body, living)).

ratio(st(i, 18, 1), obj(1),
      [ motus_ut_vita - prop(a, moved, living),
        omnes_participant_motum - prop(a, inanimate_body, moved) ],
      prop(a, inanimate_body, living)).
ratio(st(i, 18, 1), obj(2),
      [ principium_motus_localis - prop(a, inanimate_body, having_a_principle_of_local_motion),
        motus_localis_perfectior - prop(a, having_a_principle_of_local_motion, living) ],
      prop(a, inanimate_body, living)).
ratio(st(i, 18, 1), obj(3),
      [ aquae_vivae - prop(a, element, living),
        multo_magis_alia - if(prop(a, element, living), prop(a, inanimate_body, living)) ],
      prop(a, inanimate_body, living)).
ratio(st(i, 18, 1), sed_contra,
      [ infra_plantas - prop(a, inanimate_body, below_plants),
        ultimus_gradus_vitae - prop(e, below_plants, living) ],
      prop(e, inanimate_body, living)).
%   We see what lives from what manifestly lives: an animal lives while
%   it has movement from itself, and is dead when it is moved only by
%   another.  So properly living things are those that move themselves
%   by some kind of movement or operation; what is moved only by another
%   does not live, except by a likeness.
ratio(st(i, 18, 1), respondeo(1),
      [ proprie_viventia - prop(a, living, moving_itself) ],
      prop(a, living, moving_itself)).
ratio(st(i, 18, 1), respondeo(2),
      [ moventur_ab_alio - prop(a, inanimate_body, moved_only_by_another),
        subintellecta - prop(e, moved_only_by_another, moving_itself),
        proprie_viventia - prop(a, living, moving_itself) ],
      prop(e, inanimate_body, living)).

%   Ad 1: movement is called the life of natural bodies by a likeness,
%   not properly.
solutio(st(i, 18, 1), 1, distinguo(motus_ut_vita, sensus(per_similitudinem), sensus(per_proprietatem))).
%   Ad 2: heavy and light bodies are moved only when outside their
%   natural disposition, and by an extrinsic mover, so they do not move
%   themselves as living bodies do.
solutio(st(i, 18, 1), 2, distinguo(motus_localis_perfectior, sensus(a_movente_intrinseco), sensus(a_movente_extrinseco))).
%   Ad 3: waters are called living by a likeness, as they seem to move
%   themselves; they have their movement from the cause that generates
%   them.
solutio(st(i, 18, 1), 3, distinguo(aquae_vivae, sensus(per_similitudinem), sensus(per_proprietatem))).

st_cite(motus_ut_vita, 'Philosophus dicit, in VIII Physic., quod motus est ut vita quaedam natura existentibus omnibus', 'the Philosopher says (Phys. viii) that movement is like a kind of life possessed by all things existing in nature').
st_cite(omnes_participant_motum, 'omnes res naturales participant motum', 'all natural things participate in movement').
st_cite(principium_motus_localis, 'omnia corpora naturalia habent aliquod principium motus localis', 'all natural bodies have some principle of local movement').
st_cite(motus_localis_perfectior, 'plantae dicuntur vivere, inquantum habent in seipsis principium motus augmenti et decrementi; sed motus localis est perfectior et prior secundum naturam',
        'plants are said to live because they have in themselves a principle of movement of growth and decay; but local movement is naturally more perfect than, and prior to, movement of growth and decay').
st_cite(aquae_vivae, 'inter corpora naturalia imperfectiora sunt elementa; sed eis attribuitur vita, dicuntur enim aquae vivae', 'amongst natural bodies the elements are the less perfect; yet life is attributed to them, for we speak of living waters').
st_cite(multo_magis_alia, 'ergo multo magis alia corpora naturalia vitam habent', 'much more, therefore, have other physical bodies life').
st_cite(infra_plantas, 'corpora inanimata sunt infra plantas', 'inanimate bodies come below plants').
st_cite(ultimus_gradus_vitae, 'Dionysius dicit, VI cap. de Div. Nom., quod plantae secundum ultimam resonantiam vitae habent vivere', 'Dionysius says (Div. Nom. vi) that plants have life in the last degree of the echo of life').
st_cite(proprie_viventia, 'illa proprie sunt viventia, quae seipsa secundum aliquam speciem motus movent; ut sic viventia dicantur quaecumque se agunt ad motum vel operationem aliquam',
        'those things are properly called living that move themselves by some kind of movement; so that all things are said to be alive that determine themselves to movement or operation of any kind').
st_cite(moventur_ab_alio, 'quando iam ex se non habet aliquem motum, sed movetur tantum ab alio, tunc dicitur animal mortuum; ea vero in quorum natura non est ut se agant ad aliquem motum vel operationem, viventia dici non possunt, nisi per aliquam similitudinem',
        'when it no longer has any movement of itself, but is only moved by another power, then its life is said to fail; and those things in whose nature there is no capacity of self-movement cannot be called living, unless by a similitude').

%   ================================================================
%   a.2  Utrum vita sit quaedam operatio.

conclusio(st(i, 18, 2), prop(a, life_properly, the_being_of_the_living)).
conclusio(st(i, 18, 2), prop(e, life_properly, an_operation)).

ratio(st(i, 18, 2), obj(1),
      [ vivere_per_quatuor - prop(a, life_properly, divided_into_operations),
        dividitur_per_sui_generis - prop(a, divided_into_operations, an_operation) ],
      prop(a, life_properly, an_operation)).
ratio(st(i, 18, 2), obj(2),
      [ activa_et_contemplativa - prop(a, life_properly, distinguished_by_operations),
        diversificantur_operationibus - prop(a, distinguished_by_operations, an_operation) ],
      prop(a, life_properly, an_operation)).
ratio(st(i, 18, 2), obj(3),
      [ haec_est_vita_aeterna - prop(i, life_properly, an_operation) ],
      prop(i, life_properly, an_operation)).
ratio(st(i, 18, 2), sed_contra,
      [ vivere_viventibus_esse - prop(a, life_properly, the_being_of_the_living) ],
      prop(a, life_properly, the_being_of_the_living)).
%   The name "life" is taken from something outwardly apparent, moving
%   oneself, but imposed to signify the substance to which it belongs
%   by its nature to move itself; so to live is to be in such a nature,
%   and "living" is a substantial predicate, not an accidental one.
ratio(st(i, 18, 2), respondeo(1),
      [ impositum_ad_substantiam - prop(a, life_properly, signifying_the_substance_that_moves_itself),
        vivere_esse_in_tali_natura - prop(a, signifying_the_substance_that_moves_itself, the_being_of_the_living) ],
      prop(a, life_properly, the_being_of_the_living)).
ratio(st(i, 18, 2), respondeo(2),
      [ vivum_substantiale - prop(a, life_properly, substantial_predicate),
        subintellecta - prop(e, substantial_predicate, an_operation) ],
      prop(e, life_properly, an_operation)).

%   Ad 1: the Philosopher takes "to live" there for the being of what so
%   operates, the natures of the four genera of living things.
solutio(st(i, 18, 2), 1, distinguo(vivere_per_quatuor, sensus(pro_esse_sic_operantium), sensus(pro_operationibus))).
%   Ad 2: the operation one is inclined to and orders his life to is
%   called his life by a likeness; so are the active and contemplative
%   lives distinguished, and so knowing God is called eternal life.
solutio(st(i, 18, 2), 2, distinguo(activa_et_contemplativa, sensus(per_similitudinem), sensus(per_proprietatem))).
solutio(st(i, 18, 2), 3, distinguo(haec_est_vita_aeterna, sensus(per_similitudinem), sensus(per_proprietatem))).

st_cite(vivere_per_quatuor, 'Philosophus in II de Anima distinguit vivere per quatuor, scilicet alimento uti, sentire, moveri secundum locum, et intelligere', 'the Philosopher (De Anima ii) distinguishes life by four operations: nourishment, sensation, local movement and understanding').
st_cite(dividitur_per_sui_generis, 'nihil dividitur nisi per ea quae sunt sui generis; ergo vita est operatio quaedam', 'nothing is divided except into parts of the same genus; therefore life is an operation').
st_cite(activa_et_contemplativa, 'vita activa dicitur alia esse a contemplativa', 'the active life is said to be different from the contemplative').
st_cite(diversificantur_operationibus, 'contemplativi ab activis non diversificantur nisi secundum operationes quasdam', 'the contemplative is only distinguished from the active by certain operations').
st_cite(haec_est_vita_aeterna, 'cognoscere Deum est operatio quaedam; haec autem est vita, ut patet per illud Ioan. XVII, haec est autem vita aeterna, ut cognoscant te solum verum Deum',
        'to know God is an operation; and this is life, as is clear from Jn. 17:3: now this is eternal life, that they may know Thee, the only true God').
st_cite(vivere_viventibus_esse, 'Philosophus dicit, in II de Anima, vivere viventibus est esse', 'the Philosopher says (De Anima ii): in living things, to live is to be').
st_cite(impositum_ad_substantiam, 'vitae nomen sumitur ex quodam exterius apparenti circa rem, quod est movere seipsum; non tamen est impositum ad hoc significandum, sed ad significandam substantiam cui convenit secundum suam naturam movere seipsam',
        'the word life is taken from something outwardly apparent, namely self-movement, yet it is not imposed to signify this, but rather a substance to which self-movement belongs according to its nature').
st_cite(vivere_esse_in_tali_natura, 'vivere nihil aliud est quam esse in tali natura, et vita significat hoc ipsum, sed in abstracto', 'to live is nothing else than to exist in this or that nature; and life signifies this, though in the abstract').
st_cite(vivum_substantiale, 'vivum non est praedicatum accidentale, sed substantiale', 'living is not an accidental but an essential predicate').

%   ================================================================
%   a.3  Utrum Deo conveniat vita.

conclusio(st(i, 18, 3), prop(a, god, having_life_most_properly)).

ratio(st(i, 18, 3), obj(1),
      [ vivere_movere_seipsa - prop(a, having_life_most_properly, moving_itself),
        deo_non_competit_moveri - prop(e, god, moving_itself) ],
      prop(e, god, having_life_most_properly)).
ratio(st(i, 18, 3), obj(2),
      [ anima_principium_vitae - prop(a, having_life_most_properly, having_a_principle_of_life),
        deus_sine_principio - prop(e, god, having_a_principle_of_life) ],
      prop(e, god, having_life_most_properly)).
ratio(st(i, 18, 3), obj(3),
      [ anima_vegetabilis - prop(a, having_life_most_properly, having_a_vegetative_soul),
        incorporeis_non_competit - prop(e, god, having_a_vegetative_soul) ],
      prop(e, god, having_life_most_properly)).
ratio(st(i, 18, 3), sed_contra,
      [ in_deum_vivum - prop(a, god, having_life_most_properly) ],
      prop(a, god, having_life_most_properly)).
%   The more perfectly a thing acts from itself, the more perfect its
%   life.  That whose act of understanding is its very nature, and which
%   has nothing determined to it by another, has life in the highest
%   degree: such is God (q.14 a.4).
ratio(st(i, 18, 3), respondeo,
      [ ex(st(i, 14, 4)) - prop(a, god, whose_being_is_his_understanding),
        perfectissime_vivit - prop(a, whose_being_is_his_understanding, having_life_most_properly) ],
      prop(a, god, having_life_most_properly)).

%   Ad 1: there is an action that remains in the agent, as to
%   understand, called its movement by a likeness; so what understands
%   itself is said to move itself, not as movement is the act of the
%   imperfect.
solutio(st(i, 18, 3), 1, distinguo(deo_non_competit_moveri, sensus(motus_imperfecti), sensus(actus_perfecti))).
%   Ad 2: as God is His own being and understanding, so is He His own
%   life; He lives without a principle of life.
solutio(st(i, 18, 3), 2, distinguo(anima_principium_vitae, sensus(in_nobis), sensus(in_deo))).
%   Ad 3: life here below is received in a corruptible nature, needing
%   generation and food; not so in incorruptible things.
solutio(st(i, 18, 3), 3, distinguo(anima_vegetabilis, sensus(in_natura_corruptibili), sensus(in_rebus_incorruptibilibus))).

st_cite(vivere_movere_seipsa, 'vivere dicuntur aliqua secundum quod movent seipsa', 'things are said to live inasmuch as they move themselves').
st_cite(deo_non_competit_moveri, 'Deo non competit moveri; ergo neque vivere', 'movement does not belong to God; neither therefore does life').
st_cite(anima_principium_vitae, 'in omnibus quae vivunt, est accipere aliquod vivendi principium; unde dicitur in II de Anima, quod anima est viventis corporis causa et principium',
        'in all living things we must needs suppose some principle of life; hence it is said (De Anima ii) that the soul is the cause and principle of the living body').
st_cite(deus_sine_principio, 'Deus non habet aliquod principium', 'God has no principle').
st_cite(anima_vegetabilis, 'principium vitae in rebus viventibus quae apud nos sunt, est anima vegetabilis, quae non est nisi in rebus corporalibus', 'the principle of life in the living things that exist among us is the vegetative soul, which exists only in corporeal things').
st_cite(incorporeis_non_competit, 'ergo rebus incorporalibus non competit vivere', 'therefore life does not belong to incorporeal things').
st_cite(in_deum_vivum, 'dicitur in Psalmo LXXXIII: cor meum et caro mea exultaverunt in Deum vivum', 'it is said (Ps. 83:3): my heart and my flesh have rejoiced in the living God').
st_cite(perfectissime_vivit, 'illud cuius sua natura est ipsum eius intelligere, et cui id quod naturaliter habet, non determinatur ab alio, hoc est quod obtinet summum gradum vitae; huiusmodi autem est Deus',
        'that being whose act of understanding is its very nature, and which, in what it naturally possesses, is not determined by another, must have life in the most perfect degree; such is God').

%   ================================================================
%   a.4  Utrum omnia sint vita in Deo.

conclusio(st(i, 18, 4), prop(a, made_by_god_at_some_time, the_divine_life_as_in_god)).

ratio(st(i, 18, 4), obj(1),
      [ in_ipso_movemur - if(prop(a, made_by_god_at_some_time, the_divine_life_as_in_god), prop(a, made_by_god_at_some_time, motion_in_god)),
        non_omnia_motus - prop(e, made_by_god_at_some_time, motion_in_god) ],
      prop(o, made_by_god_at_some_time, the_divine_life_as_in_god)).
ratio(st(i, 18, 4), obj(2),
      [ exemplata_conformari - if(prop(o, made_by_god_at_some_time, living), prop(o, made_by_god_at_some_time, the_divine_life_as_in_god)),
        non_omnia_vivunt - prop(o, made_by_god_at_some_time, living) ],
      prop(o, made_by_god_at_some_time, the_divine_life_as_in_god)).
ratio(st(i, 18, 4), obj(3),
      [ verius_in_deo - if(prop(a, made_by_god_at_some_time, the_divine_life_as_in_god), prop(a, made_by_god_at_some_time, truer_in_god_than_in_itself)),
        in_seipsis_in_actu - prop(e, made_by_god_at_some_time, truer_in_god_than_in_itself) ],
      prop(o, made_by_god_at_some_time, the_divine_life_as_in_god)).
ratio(st(i, 18, 4), obj(4),
      [ etiam_mala - if(prop(a, made_by_god_at_some_time, the_divine_life_as_in_god), prop(a, evil, the_divine_life_as_in_god)),
        mala_non_vita - prop(e, evil, the_divine_life_as_in_god) ],
      prop(o, made_by_god_at_some_time, the_divine_life_as_in_god)).
ratio(st(i, 18, 4), sed_contra,
      [ in_ipso_vita_erat - prop(a, made_by_god_at_some_time, the_divine_life_as_in_god) ],
      prop(a, made_by_god_at_some_time, the_divine_life_as_in_god)).
%   The life of God is His understanding; in God the intellect, the
%   thing understood and the act of understanding are the same; so
%   whatever is in God as understood is His life.  All things made by
%   God are in Him as understood (q.15 a.2 ad 4).
ratio(st(i, 18, 4), respondeo,
      [ omnia_in_ipso_ut_intellecta - prop(a, made_by_god_at_some_time, in_god_as_understood_by_him),
        vivere_dei_intelligere - prop(a, in_god_as_understood_by_him, the_divine_life_as_in_god) ],
      prop(a, made_by_god_at_some_time, the_divine_life_as_in_god)).
ratio(st(i, 18, 4), ad(1),
      [ omnia_in_ipso_ut_intellecta - prop(a, made_by_god_at_some_time, in_god_as_understood_by_him),
        vivere_dei_intelligere - prop(a, in_god_as_understood_by_him, the_divine_life_as_in_god) ],
      prop(a, made_by_god_at_some_time, the_divine_life_as_in_god)).
ratio(st(i, 18, 4), ad(2),
      [ omnia_in_ipso_ut_intellecta - prop(a, made_by_god_at_some_time, in_god_as_understood_by_him),
        vivere_dei_intelligere - prop(a, in_god_as_understood_by_him, the_divine_life_as_in_god) ],
      prop(a, made_by_god_at_some_time, the_divine_life_as_in_god)).
%   Ad 4: evils are in God's knowledge, but not as created or preserved
%   by Him, nor as having an idea in Him (q.15 a.3 ad 1); so they are
%   not life in God.
ratio(st(i, 18, 4), ad(4),
      [ mala_non_habent_rationem - prop(e, evil, the_divine_life_as_in_god) ],
      prop(e, evil, the_divine_life_as_in_god)).

%   Ad 1: things are in God as contained and preserved by His power (and
%   so we live, move and are in Him), and as in the knower, by their
%   proper ideas, which are the divine essence: so they are life, not
%   movement.
solutio(st(i, 18, 4), 1, distinguo(in_ipso_movemur, sensus(ut_contenta_virtute_divina), sensus(ut_in_cognoscente))).
%   Ad 2: the exemplified must be conformed to the exemplar as to the
%   nature of the form, not as to the mode of being.
solutio(st(i, 18, 4), 2, distinguo(exemplata_conformari, sensus(secundum_rationem_formae), sensus(secundum_modum_essendi))).
%   Ad 3: natural things have truer being simply in the divine mind,
%   uncreated; but being this, man or horse, truer in their own nature.
solutio(st(i, 18, 4), 3, distinguo(in_seipsis_in_actu, sensus(esse_hoc_ut_homo), sensus(esse_simpliciter))).
%   Ad 4 also grants the other half of the objection: what never is,
%   was or will be can be called life in God as understood by Him,
%   "secundum quod vivere nominat intelligere tantum", not as life
%   implies a principle of operation.  Only the inference to evils is
%   denied, and only it is encoded.
solutio(st(i, 18, 4), 4, nego(etiam_mala)).

st_cite(in_ipso_movemur, 'dicitur Act. XVII: in ipso vivimus, movemur et sumus; sed non omnia in Deo sunt motus; ergo non omnia in ipso sunt vita',
        'it is said (Acts 17:28): in Him we live, and move, and be; but not all things in God are movement; therefore not all things are life in Him').
st_cite(non_omnia_motus, 'non omnia in Deo sunt motus', 'not all things in God are movement').
st_cite(exemplata_conformari, 'omnia sunt in Deo sicut in primo exemplari; sed exemplata debent conformari exemplari', 'all things are in Him as their first model; but things modelled ought to conform to the model').
st_cite(non_omnia_vivunt, 'non omnia vivunt in seipsis', 'not all things have life in themselves').
st_cite(verius_in_deo, 'substantia vivens est melior qualibet substantia non vivente; si igitur ea quae in seipsis non vivunt, in Deo sunt vita, videtur quod verius sint res in Deo quam in seipsis',
        'a living substance is better than a substance that does not live; if, therefore, things which in themselves have not life are life in God, it seems that things exist more truly in God than in themselves').
st_cite(in_seipsis_in_actu, 'quod tamen videtur esse falsum, cum in seipsis sint in actu, in Deo vero in potentia', 'but this appears to be false; since in themselves they exist actually, but in God potentially').
st_cite(etiam_mala, 'si omnia sunt vita in Deo, inquantum sunt scita ab ipso, videtur quod etiam mala sunt vita in Deo', 'if all things are life in God, inasmuch as they are known by Him, it seems that even bad things are life in God').
st_cite(mala_non_vita, 'quod videtur inconveniens', 'this appears inadmissible').
st_cite(in_ipso_vita_erat, 'dicitur Ioan. I: quod factum est, in ipso vita erat; sed omnia praeter Deum facta sunt', 'it is said (Jn. 1:3,4): what was made, in Him was life; but all things were made, except God').
st_cite(omnia_in_ipso_ut_intellecta, 'omnia quae facta sunt a Deo, sunt in ipso ut intellecta', 'all things that have been made by God are in Him as things understood').
st_cite(vivere_dei_intelligere, 'vivere Dei est eius intelligere; in Deo autem est idem intellectus et quod intelligitur, et ipsum intelligere eius; unde quidquid est in Deo ut intellectum, est ipsum vivere vel vita eius',
        'the life of God is His understanding; in God the intellect, the thing understood, and the act of understanding are one and the same; hence whatever is in God as understood is the very living or life of God').
st_cite(mala_non_habent_rationem, 'mala non sunt in Deo sicut creata a Deo vel conservata ab ipso, neque sicut habentia rationem in Deo; unde non potest dici quod mala sint vita in Deo',
        'evil things are not in God as created or preserved by Him, nor as having their type in God; hence it cannot be said that evil things are life in God').
