/*  summa/prima_pars/q038.pl -- I q.38, De nomine doni: the arguments
    of the two articles.

    "Gift" implies an aptitude to be given; what is given is "of" the
    giver and given that it may be the receiver's; a divine person is
    "of" another by origin, and can be had by the rational creature
    joined to God, to use and enjoy, which it cannot reach by its own
    power: so it belongs to a divine person to be given, and to be Gift
    (a.1).  A gift is properly a gratuitous giving, whose ratio is
    love; love is the first gift, through which all gratuitous gifts are
    given; the Holy Ghost proceeds as Love, and so as the first Gift:
    "Gift", taken personally, is His proper name (a.2).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum donum sit nomen personale.

conclusio(st(i, 38, 1), prop(a, nomen_doni, a_personal_name_in_god)).

ratio(st(i, 38, 1), obj(1),
      [ personale_importat_distinctionem - prop(a, a_personal_name_in_god, implying_a_distinction_in_god),
        spiritus_dat_seipsum - prop(e, nomen_doni, implying_a_distinction_in_god) ],
      prop(e, nomen_doni, a_personal_name_in_god)).
ratio(st(i, 38, 1), obj(2),
      [ essentia_donum_patris - prop(a, nomen_doni, said_of_the_divine_essence),
        nullum_personale_essentiae - prop(e, said_of_the_divine_essence, a_personal_name_in_god) ],
      prop(e, nomen_doni, a_personal_name_in_god)).
ratio(st(i, 38, 1), obj(3),
      [ nihil_subiectum_in_personis - prop(e, implying_subjection, a_personal_name_in_god),
        donum_importat_subiectionem - prop(a, nomen_doni, implying_subjection) ],
      prop(e, nomen_doni, a_personal_name_in_god)).
ratio(st(i, 38, 1), obj(4),
      [ donum_ex_tempore - prop(a, nomen_doni, said_of_god_from_time),
        personalia_ab_aeterno - prop(e, said_of_god_from_time, a_personal_name_in_god) ],
      prop(e, nomen_doni, a_personal_name_in_god)).
ratio(st(i, 38, 1), sed_contra,
      [ donum_nihil_aliud_quam_spiritus - prop(a, nomen_doni, naming_nothing_else_than_the_holy_ghost),
        spiritus_sanctus_nomen_personale - prop(a, naming_nothing_else_than_the_holy_ghost, a_personal_name_in_god) ],
      prop(a, nomen_doni, a_personal_name_in_god)).
%   "Gift" implies an aptitude to be given; what is given is of the
%   giver, and is given to be the receiver's; a divine person is of
%   another by origin, and is had by the rational creature, which
%   cannot reach this by its own power, so it must be given from above.
ratio(st(i, 38, 1), respondeo,
      [ aptitudo_ut_donetur - prop(a, nomen_doni, implying_an_aptitude_to_be_given_by_one_whose_it_is_by_origin),
        divinae_personae_competit_dari - prop(a, implying_an_aptitude_to_be_given_by_one_whose_it_is_by_origin, a_personal_name_in_god) ],
      prop(a, nomen_doni, a_personal_name_in_god)).

%   Ad 1: a thing is "of" another by identity (so the Holy Ghost gives
%   Himself), as possession (so a created gift), or by origin only (so
%   the Son is the Father's, the Holy Ghost both's); in this third way
%   the gift is distinguished personally from the giver.
solutio(st(i, 38, 1), 1, distinguo(spiritus_dat_seipsum, sensus(prout_donum_est_dantis_per_modum_identitatis), sensus(prout_donum_est_dantis_per_originem_tantum))).
%   Ad 2: the essence is the Father's gift in the first way, by
%   identity.
solutio(st(i, 38, 1), 2, distinguo(essentia_donum_patris, sensus(prout_donum_dicitur_per_modum_identitatis), sensus(prout_donum_dicitur_dantis_per_originem))).
%   Ad 3: "gift" as a personal name imports not subjection but origin
%   only, toward the giver, and free use or enjoyment toward the
%   receiver.
solutio(st(i, 38, 1), 3, distinguo(donum_importat_subiectionem, sensus(prout_donum_est_alicuius_ut_possessio_vel_servus), sensus(secundum_quod_donum_est_nomen_personale_quod_originem_tantum_importat))).
%   Ad 4: a gift is so called not from being actually given but from
%   its aptitude to be given; the divine person is Gift from eternity,
%   though given in time.
solutio(st(i, 38, 1), 4, distinguo(donum_ex_tempore, sensus(quantum_ad_dationem_in_actu), sensus(quantum_ad_aptitudinem_ut_possit_dari))).

st_cite(personale_importat_distinctionem, 'omne enim nomen personale importat aliquam distinctionem in divinis', 'every personal name imports a distinction in God').
st_cite(spiritus_dat_seipsum, 'sed nomen doni non importat aliquam distinctionem in divinis, dicit enim Augustinus, XV de Trin., quod spiritus sanctus ita datur sicut Dei donum, ut etiam seipsum det sicut Deus; ergo donum non est nomen personale', 'but the name of gift does not import any distinction in God; for Augustine says (De Trin. xv, 19): that the Holy Ghost is so given as God''s gift, that He also gives Himself as God; therefore gift is not a personal name').
st_cite(essentia_donum_patris, 'sed essentia divina est donum quod pater dat filio, ut patet per Hilarium, IX de Trin.', 'but the divine essence is the Father''s gift to the Son, as Hilary says (De Trin. ix)').
st_cite(nullum_personale_essentiae, 'nullum nomen personale convenit essentiae divinae; ergo donum non est nomen personale', 'no personal name belongs to the divine essence; therefore gift is not a personal name').
st_cite(nihil_subiectum_in_personis, 'secundum Damascenum, nihil est subiectum aut serviens in divinis personis', 'according to Damascene (De Fide Orth. iv, 19) there is no subjection or service in the divine persons').
st_cite(donum_importat_subiectionem, 'sed donum importat quandam subiectionem et ad eum cui datur, et ad eum a quo datur; ergo donum non est nomen personale', 'but gift implies a subjection both as regards him to whom it is given, and as regards him by whom it is given; therefore gift is not a personal name').
st_cite(donum_ex_tempore, 'donum importat respectum ad creaturam, et ita videtur de Deo dici ex tempore', 'gift imports relation to the creature, and it thus seems to be said of God in time').
st_cite(personalia_ab_aeterno, 'sed nomina personalia dicuntur de Deo ab aeterno, ut pater et filius; ergo donum non est nomen personale', 'but personal names are said of God from eternity; as Father, and Son; therefore gift is not a personal name').
st_cite(donum_nihil_aliud_quam_spiritus, 'Augustinus dicit, XV de Trin., sicut corpus carnis nihil aliud est quam caro, sic donum spiritus sancti nihil aliud est quam spiritus sanctus', 'Augustine says (De Trin. xv, 19): as the body of flesh is nothing but flesh; so the gift of the Holy Ghost is nothing but the Holy Ghost').
st_cite(spiritus_sanctus_nomen_personale, 'sed spiritus sanctus est nomen personale; ergo et donum', 'but the Holy Ghost is a personal name; so also therefore is gift').
st_cite(aptitudo_ut_donetur, 'in nomine doni importatur aptitudo ad hoc quod donetur; quod autem donatur, habet habitudinem et ad id a quo datur, et ad id cui datur, non enim daretur ab aliquo nisi esset eius; et ad hoc alicui datur, ut eius sit; persona autem divina dicitur esse alicuius, vel secundum originem, sicut filius est patris; vel inquantum ab aliquo habetur', 'the word gift imports an aptitude for being given; and what is given has an aptitude or relation both to the giver and to that to which it is given; for it would not be given by anyone, unless it was his to give; and it is given to someone to be his; now a divine person is said to belong to another, either by origin, as the Son belongs to the Father; or as possessed by another').
st_cite(divinae_personae_competit_dari, 'unde sola creatura rationalis potest habere divinam personam; sed ad hoc quod sic eam habeat, non potest propria virtute pervenire, unde oportet quod hoc ei desuper detur; hoc enim dari nobis dicitur, quod aliunde habemus; et sic divinae personae competit dari, et esse donum', 'hence the rational creature alone can possess the divine person; nevertheless in order that it may possess Him in this manner, its own power avails nothing: hence this must be given it from above; for that is said to be given to us which we have from another source; and thus a divine person can be given, and can be a gift').

%   ================================================================
%   a.2  Utrum donum sit proprium nomen spiritus sancti.

conclusio(st(i, 38, 2), prop(a, nomen_doni, the_proper_name_of_the_holy_ghost)).

ratio(st(i, 38, 2), obj(1),
      [ filius_datus_est_nobis - prop(a, filius, given_to_us),
        donum_convenit_filio - if(prop(a, filius, given_to_us), prop(e, nomen_doni, the_proper_name_of_the_holy_ghost)) ],
      prop(e, nomen_doni, the_proper_name_of_the_holy_ghost)).
ratio(st(i, 38, 2), obj(2),
      [ proprium_significat_proprietatem - prop(a, the_proper_name_of_the_holy_ghost, signifying_a_property_of_the_holy_ghost),
        donum_non_significat_proprietatem - prop(e, nomen_doni, signifying_a_property_of_the_holy_ghost) ],
      prop(e, nomen_doni, the_proper_name_of_the_holy_ghost)).
ratio(st(i, 38, 2), obj(3),
      [ spiritus_alicuius_hominis - if(prop(e, nomen_doni, said_as_belonging_to_this_or_that_man), prop(e, nomen_doni, the_proper_name_of_the_holy_ghost)),
        non_donum_hominis - prop(e, nomen_doni, said_as_belonging_to_this_or_that_man) ],
      prop(e, nomen_doni, the_proper_name_of_the_holy_ghost)).
ratio(st(i, 38, 2), sed_contra,
      [ donum_dei_esse_est_procedere - prop(a, nomen_doni, signifying_proceeding_from_the_father_and_the_son),
        sortitur_proprium_nomen - prop(a, signifying_proceeding_from_the_father_and_the_son, the_proper_name_of_the_holy_ghost) ],
      prop(a, nomen_doni, the_proper_name_of_the_holy_ghost)).
%   A gift is properly a giving that is not returned, a gratuitous
%   giving, whose ratio is love; love is the first gift, through which
%   all gratuitous gifts are given; the Holy Ghost proceeds as love, and
%   so as the first Gift.
ratio(st(i, 38, 2), respondeo,
      [ amor_primum_donum - prop(a, nomen_doni, signifying_love_as_the_first_gift),
        spiritus_procedit_ut_amor_doni_primi - prop(a, signifying_love_as_the_first_gift, the_proper_name_of_the_holy_ghost) ],
      prop(a, nomen_doni, the_proper_name_of_the_holy_ghost)).
%   Ad 1: as the Son is properly Image, though the Holy Ghost is like the
%   Father, so the Holy Ghost is properly Gift, though the Son is given;
%   that the Son is given is itself from the Father's love.
ratio(st(i, 38, 2), ad(1),
      [ licet_filius_detur - prop(a, spiritus_sanctus, properly_called_gift_as_proceeding_as_love_though_the_son_is_also_given) ],
      prop(a, spiritus_sanctus, properly_called_gift_as_proceeding_as_love_though_the_son_is_also_given)).
%   Ad 2: "gift" imports being the giver's by origin, and so the Holy
%   Ghost's property of origin, procession.
ratio(st(i, 38, 2), ad(2),
      [ proprietas_originis - prop(a, nomen_doni, signifying_a_property_of_the_holy_ghost) ],
      prop(a, nomen_doni, signifying_a_property_of_the_holy_ghost)).

%   Ad 1: the Son too is given, as the Holy Ghost too is like the
%   Father; but as the Son is properly Image, so the Holy Ghost, as
%   proceeding as love, is properly Gift.
solutio(st(i, 38, 2), 1, distinguo(donum_convenit_filio, sensus(si_donum_diceretur_tantum_ex_eo_quod_datur), sensus(cum_proprie_dicatur_donum_qui_procedit_ut_amor))).
solutio(st(i, 38, 2), 2, nego(donum_non_significat_proprietatem)).
%   Ad 3: before it is given, a gift is the giver's only; after, it is
%   the receiver's; as "gift" does not imply actual giving, it is not
%   "man's gift" but God's; once given, it is man's.
solutio(st(i, 38, 2), 3, distinguo(non_donum_hominis, sensus(antequam_detur_cum_donum_non_importet_dationem_in_actu), sensus(postquam_iam_datum_est))).

st_cite(filius_datus_est_nobis, 'sed, sicut dicitur Isa. IX, filius datus est nobis', 'but, as is said (Isa. 9:16): a Son is given to us').
st_cite(donum_convenit_filio, 'donum enim dicitur ex eo quod datur; ... ergo esse donum convenit filio, sicut spiritui sancto', 'gift is so called from being given; ... therefore to be Gift belongs to the Son, as well as to the Holy Ghost').
st_cite(proprium_significat_proprietatem, 'omne nomen proprium alicuius personae significat aliquam eius proprietatem', 'every proper name of a person signifies a property').
st_cite(donum_non_significat_proprietatem, 'sed hoc nomen donum non significat proprietatem aliquam spiritus sancti; ergo donum non est proprium nomen spiritus sancti', 'but this word gift does not signify a property of the Holy Ghost; therefore gift is not a proper name of the Holy Ghost').
st_cite(spiritus_alicuius_hominis, 'spiritus sanctus potest dici spiritus alicuius hominis, ut supra dictum est; ergo donum non est proprium nomen spiritus sancti', 'the Holy Ghost can be called the spirit of a man, as above stated; therefore gift is not a proper name of the Holy Ghost').
st_cite(non_donum_hominis, 'sed non potest dici donum alicuius hominis, sed solum donum Dei', 'whereas He cannot be called the gift of any man, but God''s Gift only').
st_cite(donum_dei_esse_est_procedere, 'Augustinus dicit, in IV de Trin., sicut natum esse est filio a patre esse, ita spiritui sancto donum Dei esse est a patre et filio procedere', 'Augustine says (De Trin. iv, 20): as to be born is, for the Son, to be from the Father, so, for the Holy Ghost, to be the Gift of God is to proceed from Father and Son').
st_cite(sortitur_proprium_nomen, 'sed spiritus sanctus sortitur proprium nomen inquantum procedit a patre et filio; ergo et donum est proprium nomen spiritus sancti', 'but the Holy Ghost receives His proper name from the fact that He proceeds from Father and Son; therefore gift is the proper name of the Holy Ghost').
st_cite(amor_primum_donum, 'donum proprie est datio irreddibilis, secundum philosophum, idest quod non datur intentione retributionis, et sic importat gratuitam donationem; ratio autem gratuitae donationis est amor; unde manifestum est quod amor habet rationem primi doni, per quod omnia dona gratuita donantur', 'a gift is properly an unreturnable giving, as Aristotle says (Topic. iv, 4), i.e. a thing which is not given with the intention of a return, and it thus contains the idea of a gratuitous donation; now, the reason of donation being gratuitous is love; hence it is manifest that love has the nature of a first gift, through which all free gifts are given').
st_cite(spiritus_procedit_ut_amor_doni_primi, 'unde, cum spiritus sanctus procedat ut amor, sicut iam dictum est, procedit in ratione doni primi; donum, secundum quod personaliter sumitur in divinis, est proprium nomen spiritus sancti', 'so since the Holy Ghost proceeds as love, as stated above, He proceeds as the first gift; gift, taken personally in God, is the proper name of the Holy Ghost').
st_cite(licet_filius_detur, 'sicut filius, quia procedit per modum verbi, quod de ratione sua habet quod sit similitudo sui principii dicitur proprie imago, licet etiam spiritus sanctus sit similis patri; ita etiam spiritus sanctus, quia a patre procedit ut amor, dicitur proprie donum, licet etiam filius detur; hoc enim ipsum quod filius datur, est ex patris amore', 'as the Son is properly called the Image because He proceeds by way of a word, whose nature it is to be the similitude of its principle, although the Holy Ghost also is like to the Father; so also, because the Holy Ghost proceeds from the Father as love, He is properly called Gift, although the Son, too, is given; for that the Son is given is from the Father''s love').
st_cite(proprietas_originis, 'in nomine doni importatur quod sit dantis per originem; et sic importatur proprietas originis spiritus sancti, quae est processio', 'the name gift involves the idea of belonging to the Giver through its origin; and thus it imports the property of the origin of the Holy Ghost, that is, His procession').
