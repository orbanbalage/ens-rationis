/*  metaphysics/data/kinds.pl -- the kinds of being the 24 Theses speak
    of, and what experience or demonstration gives about each.

    Only what is not derived is stated here.  The compositions of act and
    potency, simplicity, infinity, individuation, subsistence,
    corruptibility and the rest are derived from these facts by the
    rules of the metaphysics modules, and the tests check them against what the
    theses say.

    The kinds follow the grades of being of Thesis XVIII and Hugon's
    "mirus ordo" (Metaphysica, Ontologia tr. I q.3 a.3, p. 310): God;
    pure spirits; bodies, living (man, brute, plant) and lifeless.  The
    corporeal kinds reuse the IDs of the Porphyrian tree
    (logic/data/tree.pl), so that Thesis XVI can read man's grades of
    being off the tree.
*/

:- encoding(utf8).

:- discontiguous concept/2, cites/2.

%   kind(?Kind)
kind(god).
kind(angel).
kind(man).
kind(brute).
kind(plant).
kind(stone).

concept(X, kind_of_being) :- kind(X).

%   uncaused(?Kind)   The first, uncaused cause.  Thesis XXII concludes
%   it from the effects (theodicy.pl checks that each of the five ways
%   ends in this being); the ontology takes it from there.
uncaused(god).

%   mutable(?Kind)   Can be otherwise than it was: acquire or lose
%   something.  Bodies change substantially and accidentally; angels
%   change in their acts of intellect and will (Summa I q.9 a.2: "solus
%   Deus est omnino immutabilis").
mutable(angel).
mutable(man).
mutable(brute).
mutable(plant).
mutable(stone).

cites(mutable, aquinas(summa_theologiae, part(1), q(9), a(2))).

%   ----------------------------------------------------------------
%   What the senses show of bodies (Lumbreras on Thesis VIII: "extended
%   and active, divisible and yet one, multiplied in individuals while
%   keeping specific unity, subject to substantial changes").

phenomenon(K, extension)          :- body_kind(K).
phenomenon(K, substantial_change) :- body_kind(K).
phenomenon(K, many_in_one_species):- body_kind(K).

body_kind(man).
body_kind(brute).
body_kind(plant).
body_kind(stone).

concept(X, phenomenon) :- phenomenon(_, X).

%   ----------------------------------------------------------------
%   Operations.  has_operation(?Kind, ?Operation).

has_operation(god,   intellection).
has_operation(god,   volition).
has_operation(angel, intellection).
has_operation(angel, volition).
has_operation(man,   intellection).
has_operation(man,   volition).
has_operation(man,   sensation).
has_operation(man,   nutrition).
has_operation(brute, sensation).
has_operation(brute, nutrition).
has_operation(plant, nutrition).
has_operation(stone, transient_action).

%   operation_mode(?Operation, ?Mode)
%     inorganic  exercised without a bodily organ (Summa I q.75 a.2-3:
%                "solum intelligere, inter opera animae, sine organo
%                corporeo exercetur"; the will follows the intellect);
%     organic    exercised by an organ ("in videndo immutatur pupilla");
%     transient  the action of a lifeless body on another.
operation_mode(intellection,     inorganic).
operation_mode(volition,         inorganic).
operation_mode(sensation,        organic).
operation_mode(nutrition,        organic).
operation_mode(transient_action, transient).

%   immanent(?Operation)   stays in the agent as its perfection: the
%   mark of life (Summa I q.18 a.1-2: living things "seipsa ...
%   movent").
immanent(intellection).
immanent(volition).
immanent(sensation).
immanent(nutrition).

%   cognitive(?Operation)  receives the form of another (Summa I q.14 a.1).
cognitive(intellection).
cognitive(sensation).

%   faculty_for(?Operation, ?Faculty)   the power each operation comes
%   from (Thesis XVII).
faculty_for(intellection, intellect).
faculty_for(volition,     will).
faculty_for(sensation,    sense).
faculty_for(nutrition,    vegetative_power).

concept(X, operation) :- operation_mode(X, _).
concept(X, operation_mode) :- operation_mode(_, X).
concept(X, faculty) :- faculty_for(_, X).

%   ----------------------------------------------------------------
%   Substantial forms.  substantial_form_of(?Kind, ?Form).  The forms of
%   living bodies are souls (Thesis XIII).

substantial_form_of(angel, angelic_form).
substantial_form_of(man,   rational_soul).
substantial_form_of(brute, sensitive_soul).
substantial_form_of(plant, vegetative_soul).
substantial_form_of(stone, form_of_mixed_body).

concept(X, substantial_form) :- substantial_form_of(_, X).

%   organic_body(?Kind)  has heterogeneous parts, a moving part and a
%   moved part (Thesis XIII).
organic_body(man).
organic_body(brute).
organic_body(plant).

%   ----------------------------------------------------------------
%   Individuals, to test individuation (Thesis XI).  Peter and Paul are
%   in the Porphyrian tree; two angels are named here.  God, Michael and
%   Gabriel are singular names: none is an individual of a species in
%   the tree (God is in no genus, Summa I q.3 a.5).

angel_individual(michael).
angel_individual(gabriel).

singular_name(god).
singular_name(michael).
singular_name(gabriel).

concept(X, individual) :- angel_individual(X).
