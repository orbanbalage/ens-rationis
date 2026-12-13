/*  metaphysics/data/texts_en.pl -- English versions of the passages in
    texts_la.pl.

    The Summa is quoted from the translation of the Fathers of the
    English Dominican Province (second edition, 1920), as printed on
    isidore.co; De Principiis Naturae from R. A. Kocourek's translation
    (1948), as printed there.  Both are marked
    translator(Id, en, published(...)).

    Hugon's Metaphysica has no published English translation; those
    passages are translated here and marked translator(Id, en, claude).
*/

:- encoding(utf8).

:- discontiguous text/3, source/3, translator/3.

%   ---------------------------------------------------------------- St Thomas

text(aquinas_act_divides_being, en,
     "since power and act divide being and every kind of being, we must refer a power and its act to the same genus.").
source(aquinas_act_divides_being, en, aquinas(summa_theologiae, part(1), q(77), a(1))).
translator(aquinas_act_divides_being, en, published(dominican_fathers_1920)).

text(aquinas_form_contracted, en,
     "On the other hand, form is not made perfect by matter, but rather is contracted by matter; and hence the infinite, regarded on the part of the form not determined by matter, has the nature of something perfect. Now being is the most formal of all things, as appears from what is shown above (Question [4], Article [1], Objection [3]). Since therefore the divine being is not a being received in anything, but He is His own subsistent being as was shown above (Question [3], Article [4]), it is clear that God Himself is infinite and perfect.").
source(aquinas_form_contracted, en, aquinas(summa_theologiae, part(1), q(7), a(1))).
translator(aquinas_form_contracted, en, published(dominican_fathers_1920)).

text(aquinas_subsistent_esse_one, en,
     "Now it has been shown above (Question [3], Article [4]) when treating of the divine simplicity that God is the essentially self-subsisting Being; and also it was shown (Question [11], Articles [3],4) that subsisting being must be one; as, if whiteness were self-subsisting, it would be one, since whiteness is multiplied by its recipients. Therefore all beings apart from God are not their own being, but are beings by participation.").
source(aquinas_subsistent_esse_one, en, aquinas(summa_theologiae, part(1), q(44), a(1))).
translator(aquinas_subsistent_esse_one, en, published(dominican_fathers_1920)).

text(aquinas_essence_is_esse, en,
     "Secondly, existence is that which makes every form or nature actual; for goodness and humanity are spoken of as actual, only because they are spoken of as existing. Therefore existence must be compared to essence, if the latter is a distinct reality, as actuality to potentiality. Therefore, since in God there is no potentiality, as shown above (Article [1]), it follows that in Him essence does not differ from existence. Therefore His essence is His existence.").
source(aquinas_essence_is_esse, en, aquinas(summa_theologiae, part(1), q(3), a(4))).
translator(aquinas_essence_is_esse, en, published(dominican_fathers_1920)).

text(aquinas_analogy_one_to_another, en,
     "Therefore it must be said that these names are said of God and creatures in an analogous sense, i.e. according to proportion. Now names are thus used in two ways: either according as many things are proportionate to one, thus for example \"healthy\" predicated of medicine and urine in relation and in proportion to health of a body, of which the former is the sign and the latter the cause: or according as one thing is proportionate to another, thus \"healthy\" is said of medicine and animal, since medicine is the cause of health in the animal body. And in this way some things are said of God and creatures analogically, and not in a purely equivocal nor in a purely univocal sense.").
source(aquinas_analogy_one_to_another, en, aquinas(summa_theologiae, part(1), q(13), a(5))).
translator(aquinas_analogy_one_to_another, en, published(dominican_fathers_1920)).

text(aquinas_not_equivocal, en,
     "Neither, on the other hand, are names applied to God and creatures in a purely equivocal sense, as some have said. Because if that were so, it follows that from creatures nothing could be known or demonstrated about God at all; for the reasoning would always be exposed to the fallacy of equivocation.").
source(aquinas_not_equivocal, en, aquinas(summa_theologiae, part(1), q(13), a(5))).
translator(aquinas_not_equivocal, en, published(dominican_fathers_1920)).

text(aquinas_subject_accident, en,
     "First, because a subject is compared to its accidents as potentiality to actuality; for a subject is in some sense made actual by its accidents.").
source(aquinas_subject_accident, en, aquinas(summa_theologiae, part(1), q(3), a(6))).
translator(aquinas_subject_accident, en, published(dominican_fathers_1920)).

text(aquinas_relation_real, en,
     "But relation in its own proper meaning signifies only what refers to another. Such regard to another exists sometimes in the nature of things, as in those things which by their own very nature are ordered to each other, and have a mutual inclination; and such relations are necessarily real relations; as in a heavy body is found an inclination and order to the centre; and hence there exists in the heavy body a certain respect in regard to the centre and the same applies to other things. Sometimes, however, this regard to another, signified by relation, is to be found only in the apprehension of reason comparing one thing to another, and this is a logical relation only; as, for instance, when reason compares man to animal as the species to the genus.").
source(aquinas_relation_real, en, aquinas(summa_theologiae, part(1), q(28), a(1))).
translator(aquinas_relation_real, en, published(dominican_fathers_1920)).

text(aquinas_angel_act_potency, en,
     "Reply to Objection 3: Although there is no composition of matter and form in an angel, yet there is act and potentiality. And this can be made evident if we consider the nature of material things which contain a twofold composition. The first is that of form and matter, whereby the nature is constituted. Such a composite nature is not its own existence but existence is its act. Hence the nature itself is related to its own existence as potentiality to act. Therefore if there be no matter, and supposing that the form itself subsists without matter, there nevertheless still remains the relation of the form to its very existence, as of potentiality to act. And such a kind of composition is understood to be in the angels; and this is what some say, that an angel is composed of, \"whereby he is,\" and \"what is,\" or \"existence,\" and \"what is,\" as Boethius says. For \"what is,\" is the form itself subsisting; and the existence itself is whereby the substance is; as the running is whereby the runner runs. But in God \"existence\" and \"what is\" are not different as was explained above (Question [3], Article [4]). Hence God alone is pure act.").
source(aquinas_angel_act_potency, en, aquinas(summa_theologiae, part(1), q(50), a(2), ad(3))).
translator(aquinas_angel_act_potency, en, published(dominican_fathers_1920)).

text(aquinas_concreated, en,
     "For being belongs to that which has being—that is, to what subsists in its own being. But forms and accidents and the like are called beings, not as if they themselves were, but because something is by them; as whiteness is called a being, inasmuch as its subject is white by it. Hence, according to the Philosopher (Metaph. vii, text 2) accident is more properly said to be \"of a being\" than \"a being.\" Therefore, as accidents and forms and the like non-subsisting things are to be said to co-exist rather than to exist, so they ought to be called rather \"concreated\" than \"created\" things; whereas, properly speaking, created things are subsisting beings.").
source(aquinas_concreated, en, aquinas(summa_theologiae, part(1), q(45), a(4))).
translator(aquinas_concreated, en, published(dominican_fathers_1920)).

text(aquinas_quantity_first_disposition, en,
     "Secondly, because the first disposition of matter is dimensive quantity, hence Plato also assigned \"great\" and \"small\" as the first differences of matter (Aristotle, Metaph. iv). And because the first subject is matter, the consequence is that all other accidents are related to their subject through the medium of dimensive quantity").
source(aquinas_quantity_first_disposition, en, aquinas(summa_theologiae, part(3), q(77), a(2))).
translator(aquinas_quantity_first_disposition, en, published(dominican_fathers_1920)).

text(aquinas_angels_not_conspecific, en,
     "For such things as agree in species but differ in number, agree in form, but are distinguished materially. If, therefore, the angels be not composed of matter and form, as was said above (Article [2]), it follows that it is impossible for two angels to be of one species; just as it would be impossible for there to be several whitenesses apart, or several humanities,").
source(aquinas_angels_not_conspecific, en, aquinas(summa_theologiae, part(1), q(50), a(4))).
translator(aquinas_angels_not_conspecific, en, published(dominican_fathers_1920)).

text(aquinas_modes_of_place, en,
     "For a body is in a place in a circumscribed fashion, since it is measured by the place. An angel, however, is not there in a circumscribed fashion, since he is not measured by the place, but definitively, because he is in a place in such a manner that he is not in another. But God is neither circumscriptively nor definitively there, because He is everywhere.").
source(aquinas_modes_of_place, en, aquinas(summa_theologiae, part(1), q(52), a(2))).
translator(aquinas_modes_of_place, en, published(dominican_fathers_1920)).

text(aquinas_living_move_themselves, en,
     "Whereby it is clear that those things are properly called living that move themselves by some kind of movement").
source(aquinas_living_move_themselves, en, aquinas(summa_theologiae, part(1), q(18), a(1))).
translator(aquinas_living_move_themselves, en, published(dominican_fathers_1920)).

text(aquinas_brute_souls_not_subsistent, en,
     "But Aristotle held that of the operations of the soul, understanding alone is performed without a corporeal organ. On the other hand, sensation and the consequent operations of the sensitive soul are evidently accompanied with change in the body; thus in the act of vision, the pupil of the eye is affected by a reflection of color: and so with the other senses. Hence it is clear that the sensitive soul has no \"per se\" operation of its own, and that every operation of the sensitive soul belongs to the composite. Wherefore we conclude that as the souls of brute animals have no \"per se\" operations they are not subsistent. For the operation of anything follows the mode of its being.").
source(aquinas_brute_souls_not_subsistent, en, aquinas(summa_theologiae, part(1), q(75), a(3))).
translator(aquinas_brute_souls_not_subsistent, en, published(dominican_fathers_1920)).

text(aquinas_soul_subsistent, en,
     "I answer that, It must necessarily be allowed that the principle of intellectual operation which we call the soul, is a principle both incorporeal and subsistent.").
source(aquinas_soul_subsistent, en, aquinas(summa_theologiae, part(1), q(75), a(2))).
translator(aquinas_soul_subsistent, en, published(dominican_fathers_1920)).

text(aquinas_soul_incorruptible, en,
     "Now it was shown above (Articles [2],3) that the souls of brutes are not self-subsistent, whereas the human soul is; so that the souls of brutes are corrupted, when their bodies are corrupted; while the human soul could not be corrupted unless it were corrupted \"per se.\"").
source(aquinas_soul_incorruptible, en, aquinas(summa_theologiae, part(1), q(75), a(6))).
translator(aquinas_soul_incorruptible, en, published(dominican_fathers_1920)).

text(aquinas_soul_created, en,
     "On the other hand, the rational soul is a subsistent form, as above explained (Question [75], Article [2]). Wherefore it is competent to be and to be made.").
source(aquinas_soul_created, en, aquinas(summa_theologiae, part(1), q(90), a(2))).
translator(aquinas_soul_created, en, published(dominican_fathers_1920)).

text(aquinas_one_substantial_form, en,
     "Whence we must conclude, that there is no other substantial form in man besides the intellectual soul; and that the soul, as it virtually contains the sensitive and nutritive souls, so does it virtually contain all inferior forms, and itself alone does whatever the imperfect forms do in other things.").
source(aquinas_one_substantial_form, en, aquinas(summa_theologiae, part(1), q(76), a(4))).
translator(aquinas_one_substantial_form, en, published(dominican_fathers_1920)).

text(aquinas_subject_of_powers, en,
     "Now, it is clear from what we have said above (Question [75], Articles [2],3; Question [76], Article [1], ad 1), that some operations of the soul are performed without a corporeal organ, as understanding and will. Hence the powers of these operations are in the soul as their subject. But some operations of the soul are performed by means of corporeal organs; as sight by the eye, and hearing by the ear. And so it is with all the other operations of the nutritive and sensitive parts. Therefore the powers which are the principles of these operations have their subject in the composite, and not in the soul alone.").
source(aquinas_subject_of_powers, en, aquinas(summa_theologiae, part(1), q(77), a(5))).
translator(aquinas_subject_of_powers, en, published(dominican_fathers_1920)).

text(aquinas_immateriality_knowledge, en,
     "Now the contraction of the form comes from the matter. Hence, as we have said above (Question [7], Article [1]) forms according as they are the more immaterial, approach more nearly to a kind of infinity. Therefore it is clear that the immateriality of a thing is the reason why it is cognitive; and according to the mode of immateriality is the mode of knowledge.").
source(aquinas_immateriality_knowledge, en, aquinas(summa_theologiae, part(1), q(14), a(1))).
translator(aquinas_immateriality_knowledge, en, published(dominican_fathers_1920)).

text(aquinas_agent_intellect, en,
     "Now nothing is reduced from potentiality to act except by something in act; as the senses as made actual by what is actually sensible. We must therefore assign on the part of the intellect some power to make things actually intelligible, by abstraction of the species from material conditions. And such is the necessity for an active intellect.").
source(aquinas_agent_intellect, en, aquinas(summa_theologiae, part(1), q(79), a(3))).
translator(aquinas_agent_intellect, en, published(dominican_fathers_1920)).

text(aquinas_singular_indirectly, en,
     "The reason of this is that the principle of singularity in material things is individual matter, whereas our intellect, as have said above (Question [85], Article [1]), understands by abstracting the intelligible species from such matter. Now what is abstracted from individual matter is the universal. Hence our intellect knows directly the universal only. But indirectly, and as it were by a kind of reflection, it can know the singular, because, as we have said above (Question [85], Article [7]), even after abstracting the intelligible species, the intellect, in order to understand, needs to turn to the phantasms in which it understands the species, as is said De Anima iii, 7. Therefore it understands the universal directly through the intelligible species, and indirectly the singular represented by the phantasm. And thus it forms the proposition \"Socrates is a man.\"").
source(aquinas_singular_indirectly, en, aquinas(summa_theologiae, part(1), q(86), a(1))).
translator(aquinas_singular_indirectly, en, published(dominican_fathers_1920)).

text(aquinas_will_last_end, en,
     "as the intellect naturally and of necessity adheres to the first principles, so the will adheres to the last end").
source(aquinas_will_last_end, en, aquinas(summa_theologiae, part(1), q(82), a(2))).
translator(aquinas_will_last_end, en, published(dominican_fathers_1920)).

text(aquinas_intellect_moves_will, en,
     "I answer that, A thing is said to move in two ways: First, as an end; for instance, when we say that the end moves the agent. In this way the intellect moves the will, because the good understood is the object of the will, and moves it as an end. Secondly, a thing is said to move as an agent, as what alters moves what is altered, and what impels moves what is impelled. In this way the will moves the intellect and all the powers of the soul,").
source(aquinas_intellect_moves_will, en, aquinas(summa_theologiae, part(1), q(82), a(4))).
translator(aquinas_intellect_moves_will, en, published(dominican_fathers_1920)).

text(aquinas_demonstration_quia, en,
     "And from every effect the existence of its proper cause can be demonstrated, so long as its effects are better known to us; because since every effect depends upon its cause, if the effect exists, the cause must pre-exist. Hence the existence of God, in so far as it is not self-evident to us, can be demonstrated from those of His effects which are known to us.").
source(aquinas_demonstration_quia, en, aquinas(summa_theologiae, part(1), q(2), a(2))).
translator(aquinas_demonstration_quia, en, published(dominican_fathers_1920)).

text(aquinas_first_way, en,
     "The first and more manifest way is the argument from motion. It is certain, and evident to our senses, that in the world some things are in motion. Now whatever is in motion is put in motion by another, for nothing can be in motion except it is in potentiality to that towards which it is in motion; whereas a thing moves inasmuch as it is in act. For motion is nothing else than the reduction of something from potentiality to actuality. But nothing can be reduced from potentiality to actuality, except by something in a state of actuality. Thus that which is actually hot, as fire, makes wood, which is potentially hot, to be actually hot, and thereby moves and changes it. Now it is not possible that the same thing should be at once in actuality and potentiality in the same respect, but only in different respects. For what is actually hot cannot simultaneously be potentially hot; but it is simultaneously potentially cold. It is therefore impossible that in the same respect and in the same way a thing should be both mover and moved, i.e. that it should move itself. Therefore, whatever is in motion must be put in motion by another. If that by which it is put in motion be itself put in motion, then this also must needs be put in motion by another, and that by another again. But this cannot go on to infinity, because then there would be no first mover, and, consequently, no other mover; seeing that subsequent movers move only inasmuch as they are put in motion by the first mover; as the staff moves only because it is put in motion by the hand. Therefore it is necessary to arrive at a first mover, put in motion by no other; and this everyone understands to be God.").
source(aquinas_first_way, en, aquinas(summa_theologiae, part(1), q(2), a(3))).
translator(aquinas_first_way, en, published(dominican_fathers_1920)).

text(aquinas_qui_est, en,
     "First, because of its signification. For it does not signify form, but simply existence itself. Hence since the existence of God is His essence itself, which can be said of no other (Question [3], Article [4]), it is clear that among other names this one specially denominates God, for everything is denominated by its form.").
source(aquinas_qui_est, en, aquinas(summa_theologiae, part(1), q(13), a(11))).
translator(aquinas_qui_est, en, published(dominican_fathers_1920)).

text(aquinas_create_proper_to_god, en,
     "I answer that, It sufficiently appears at the first glance, according to what precedes (Article [1]), that to create can be the action of God alone. For the more universal effects must be reduced to the more universal and prior causes. Now among all effects the most universal is being itself: and hence it must be the proper effect of the first and most universal cause, and that is God. Hence also it is said (De Causis prop., iii) that \"neither intelligence nor the soul gives us being, except inasmuch as it works by divine operation.\" Now to produce being absolutely, not as this or that being, belongs to creation. Hence it is manifest that creation is the proper act of God alone.").
source(aquinas_create_proper_to_god, en, aquinas(summa_theologiae, part(1), q(45), a(5))).
translator(aquinas_create_proper_to_god, en, published(dominican_fathers_1920)).

text(aquinas_matter_has_esse_from_form, en,
     "In this way matter differs from subject because the subject is that which does not have existence by reason of something which comes to it, rather it has complete existence of itself (per se); just as man does not have existence through whiteness. But matter has existence by reason of what comes to it because, of itself, it has incomplete existence. Hence, simply speaking, the form gives existence to matter; the accident, however, does not give existence to the subject, rather the subject gives existence to the accident; although sometimes the one is used for the other, namely matter for subject and conversely.").
source(aquinas_matter_has_esse_from_form, en, aquinas(de_principiis_naturae, c(1), n(4))).
translator(aquinas_matter_has_esse_from_form, en, published(kocourek_1948)).

text(aquinas_neither_generated, en,
     "Note, also, that prime matter, and likewise form, is neither generated nor corrupted, because every generation goes from something to something. But that from which generation takes place is matter, and that in which generation terminates is form. Therefore, if matter and form were generated, there would be a matter of matter and a form of form, and so on ad infinitum. Hence, properly speaking, there is generation only of the composite.").
source(aquinas_neither_generated, en, aquinas(de_principiis_naturae, c(2), n(15))).
translator(aquinas_neither_generated, en, published(kocourek_1948)).

%   ---------------------------------------------------------------- Hugon

text(hugon_pure_act, en,
     "If some act is neither received in a potency nor able to receive a further act, it will be unreceived and unreceptive. Such an act is necessarily most perfect and infinite. ... Hence an act unreceived and unreceptive is purely act, purely perfection, and so it is called pure act. ... An act unreceived and unreceptive exists by virtue of itself, is being from itself, that is, it is God himself.").
source(hugon_pure_act, en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), pages(279, 280))).
translator(hugon_pure_act, en, claude).

text(hugon_angelic_form, en,
     "An act that is not received in any subject, but receives a further act, can be called infinite in a certain respect, though not absolutely. Thus the angelic form is not received in any matter; on that side it has nothing to restrict and limit it. It gathers into itself the whole breadth of perfection that is in the order of essence, and the whole fullness of its species. Yet it is not its own last actuality, since it receives its last act, namely existence; on that side it becomes potency, and so imperfect and finite.").
source(hugon_angelic_form, en, hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), pages(279, 280))).
translator(hugon_angelic_form, en, claude).

text(hugon_real_distinction, en,
     "No created existence is pure act. But if existence is not distinguished from the actual essence, it will be pure act. Therefore every created existence is distinguished from the actual essence. Proof of the minor: an act unreceived and unreceptive is pure act. But if existence is not distinct from the actual essence, it will be an act unreceived and unreceptive. Therefore it will be pure act.").
source(hugon_real_distinction, en, hugon(metaphysica, loc(ontologia, tr(1), q(3), a(3)), page(309))).
translator(hugon_real_distinction, en, claude).

text(hugon_grades_of_composition, en,
     "At the highest summit stands God, in whom no real composition at all is conceived; in the next grade, after God, are the spiritual substances, in which is found a real composition of essence and esse. In the lowest grade, finally, are seen the corporeal substances, in which, besides the real composition of essence and esse, there is found a real composition of matter and form. Hence the principle of causality is best vindicated: everything in which esse is beside the essence requires a cause from which to receive esse.").
source(hugon_grades_of_composition, en, hugon(metaphysica, loc(ontologia, tr(1), q(3), a(3)), page(310))).
translator(hugon_grades_of_composition, en, claude).

text(hugon_accidental_esse, en,
     "In whatever thing accidental esse is joined to substantial esse, esse must be really distinguished from the essence. But in every created being accidental esse is joined to substantial esse: thus in a man the esse of white, the esse of wise, and so on, is joined to the substantial esse of the man. Therefore in every created being esse must be distinguished from the essence. ... For accidental esse to be joined to substantial esse, then, no other hypothesis remains than that each be received in some subject, which will be the essence.").
source(hugon_accidental_esse, en, hugon(metaphysica, loc(ontologia, tr(1), q(3), a(3)), pages(310, 311))).
translator(hugon_accidental_esse, en, claude).

text(hugon_analogy_of_being, en,
     "The analogy between God and creatures, substance and accident, is not an analogy of several to a third, but of one to another. ... The analogy of being between God and creatures, substance and accident, is an analogy of proportionality; it is also one of proportion, not formally, but virtually. Proof of the first part. There is analogy of proportionality when the notion signified by the name is found intrinsically and truly in each analogate. But the notion signified by the name being is found intrinsically in God and creatures, in substance and accident.").
source(hugon_analogy_of_being, en, hugon(metaphysica, loc(ontologia, tr(1), q(1), a(2)), pages(258, 259))).
translator(hugon_analogy_of_being, en, claude).

