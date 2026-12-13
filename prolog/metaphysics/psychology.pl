/*  metaphysics/psychology.pl -- life, the souls, the faculties,
    intellect and will: Theses XIII to XXI.
*/

:- encoding(utf8).

:- module(psychology,
          [ living/1,                % ?Kind
            soul/2,                  % ?Kind, ?Soul
            subsistent_form/1,       % ?Form
            origin/2,                % ?Form, ?How
            corruption/2,            % ?Form, ?How
            grades_of_being/2,       % ?Kind, -Grades
            faculty/3,               % ?Kind, ?Faculty, ?Subject
            immateriality/2,         % ?Kind, ?Degree
            intellectual/1,          % ?Kind
            object_of_intellect/3,   % ?Kind, ?Which, ?Object
            needs_agent_intellect/1, % ?Kind
            knows/4,                 % ?Kind, ?Object, ?Power, ?How
            wills/2,                 % ?Good, ?How
            moves/3                  % ?Mover, ?Moved, ?Respect
          ]).

:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(act_potency).
:- use_module(cosmology).
:- use_module(kb(logic/predicables)).

%   ----------------------------------------------------------------
%   Thesis XIII.  "Corpora dividuntur bifariam: quaedam enim sunt
%   viventia, quaedam expertia vitae.  In viventibus, ut in eodem
%   subiecto pars movens et pars mota per se habeantur, forma
%   substantialis, animae nomine designata, requirit organicam
%   dispositionem, seu partes heterogeneas."

%!  living(?Kind)   moves itself: has an immanent operation (Summa I
%   q.18 a.1).
living(K) :-
    user:kind(K),
    once(( user:has_operation(K, Op), user:immanent(Op) )).

%!  soul(?Kind, ?Soul)   the substantial form of a living body.
soul(K, S) :-
    corporeal(K),
    living(K),
    user:substantial_form_of(K, S).

%   ----------------------------------------------------------------
%   Theses XIV and XV.  The vegetative and sensitive souls do not
%   subsist, are not produced per se, and perish per accidens with the
%   compound; the human soul subsists, is created by God, and is
%   incorruptible.  St Thomas: a thing has esse as it has operation (I
%   q.75 a.3); the soul of a brute has no operation of its own, the
%   human soul understands without an organ (a.2); what subsists cannot
%   be corrupted per accidens, and a subsisting form cannot be corrupted
%   per se, since esse belongs to form by itself (a.6); what subsists
%   comes to be only by creation (q.90 a.2).

%!  subsistent_form(?Form)
subsistent_form(F) :-
    user:substantial_form_of(K, F),
    user:has_operation(K, Op),
    user:operation_mode(Op, inorganic), !.

%!  origin(?Form, ?How)   creation, or eduction from the potency of matter.
origin(F, creation) :-
    user:substantial_form_of(_, F),
    subsistent_form(F).
origin(F, eduction_from_matter) :-
    user:substantial_form_of(K, F),
    corporeal(K),
    \+ subsistent_form(F).

%!  corruption(?Form, ?How)   per_accidens, or none.
corruption(F, per_accidens) :-
    user:substantial_form_of(K, F),
    corporeal(K),
    \+ subsistent_form(F).
corruption(F, none) :-
    user:substantial_form_of(_, F),
    subsistent_form(F).

%   ----------------------------------------------------------------
%   Thesis XVI.  "Eadem anima rationalis ita unitur corpori, ut sit
%   eiusdem forma substantialis unica, et per ipsam habet homo ut sit
%   homo et animal et vivens et corpus et substantia et ens."
%
%   The grades are read off the Porphyrian tree: every genus above man,
%   up to the supreme genus, then being.  One substantial form gives
%   them all (Summa I q.76 a.4: "ipsa, sicut virtute continet animam
%   sensitivam et nutritivam, ita virtute continet omnes inferiores
%   formas").

%!  grades_of_being(?Kind, -Grades)   from the species up.
grades_of_being(K, Grades) :-
    user:species_of(K, _, _),
    findall(G, superior(G, K), Up),
    sort_by_rank([K|Up], Sorted),
    append(Sorted, [being], Grades).

sort_by_rank(Ts, Sorted) :-
    map_list_to_pairs(depth, Ts, Ps),
    keysort(Ps, Ks0), reverse(Ks0, Ks),
    pairs_values(Ks, Sorted).

depth(T, 0) :- user:supreme_genus(T), !.
depth(T, D) :- user:species_of(T, G, _), depth(G, D0), D is D0 + 1.

%   ----------------------------------------------------------------
%   Thesis XVII.  "Duplicis ordinis facultates, organicae et
%   inorganicae, ex anima humana per naturalem resultantiam emanant:
%   priores, ad quas sensus pertinet, in composito subiectantur,
%   posteriores in anima sola.  Est igitur intellectus facultas ab
%   organo intrinsece independens."
%
%   The subject of a power is the subject of its operation (Summa I
%   q.77 a.5).  Powers are accidents really distinct from the soul,
%   because act and potency are in the same genus and the operation is
%   an accident (I q.77 a.1; Hugon's effatum III).

%!  faculty(?Kind, ?Faculty, ?Subject)   Subject = soul_alone or compound.
faculty(K, F, Subject) :-
    user:has_operation(K, Op),
    user:faculty_for(Op, F),
    composition(K, accident, _, _),
    user:operation_mode(Op, Mode),
    mode_subject(K, Mode, Subject).

mode_subject(K, inorganic, soul_alone) :- corporeal(K), !.
mode_subject(K, inorganic, substance)  :- \+ corporeal(K), !.
mode_subject(_, organic,   compound).

%   ----------------------------------------------------------------
%   Thesis XVIII.  "Immaterialitatem necessario sequitur
%   intellectualitas, et ita quidem ut secundum gradus elongationis a
%   materia, sint quoque gradus intellectualitatis."
%
%   St Thomas, Summa I q.14 a.1: "immaterialitas alicuius rei est ratio
%   quod sit cognoscitiva; et secundum modum immaterialitatis est modus
%   cognitionis".  Lumbreras orders the grades: "In the summit of
%   intellectuality the Pure Act ...; next, the Act mixed with Potency
%   in the order of existence; then, the Act mixed with Potency in the
%   very order of essence", the human soul, which subsists though it is
%   the form of a body.  Below it, forms wholly immersed in matter.

%!  immateriality(?Kind, ?Degree)   3 highest, 0 none.
immateriality(K, 3) :- pure_act(K).
immateriality(K, 2) :- user:kind(K), \+ pure_act(K), \+ corporeal(K).
immateriality(K, 1) :- corporeal(K), user:substantial_form_of(K, F), subsistent_form(F).
immateriality(K, 0) :- corporeal(K), user:substantial_form_of(K, F), \+ subsistent_form(F).

%!  intellectual(?Kind)   Derived from immateriality alone.
intellectual(K) :- immateriality(K, D), D >= 1.

%!  object_of_intellect(?Kind, ?Which, ?Object)
%   "Adaequatum intellectionis obiectum est communiter ipsum ens;
%   proprium vero intellectus humani in praesenti statu unionis,
%   quidditatibus abstractis a conditionibus materialibus continetur."
object_of_intellect(K, adequate, being) :-
    intellectual(K).
object_of_intellect(K, proper, quiddity_of_material_things) :-
    intellectual(K),
    corporeal(K).

%   ----------------------------------------------------------------
%   Thesis XIX.  "Cognitionem ergo accipimus a rebus sensibilibus.  Cum
%   autem sensibile non sit intelligibile in actu, praeter intellectum
%   formaliter intelligentem, admittenda est in anima virtus activa,
%   quae species intelligibiles a phantasmatibus abstrahat."
%
%   Effatum V: nothing is brought from potency to act except by a being
%   in act (Summa I q.79 a.3: "Nihil autem reducitur de potentia in
%   actum, nisi per aliquod ens actu ... Oportebat igitur ponere
%   aliquam virtutem ex parte intellectus, quae faceret intelligibilia
%   in actu").  The forms of material things are intelligible only in
%   potency; a knower whose proper object they are needs an active
%   power that makes them intelligible in act.

intelligible_in_act(being_as_such).
intelligible_in_act(own_essence).

%!  needs_agent_intellect(?Kind)
needs_agent_intellect(K) :-
    object_of_intellect(K, proper, O),
    \+ intelligible_in_act(O).

%   ----------------------------------------------------------------
%   Thesis XX.  "Per has species directe universalia cognoscimus;
%   singularia sensu attingimus, tum etiam intellectu per conversionem
%   ad phantasmata; ad cognitionem vero spiritualium per analogiam
%   ascendimus."
%
%   St Thomas, Summa I q.86 a.1: "principium singularitatis in rebus
%   materialibus est materia individualis ... Quod autem a materia
%   individuali abstrahitur, est universale."

%!  knows(?Kind, ?Object, ?Power, ?How)
knows(K, universal, intellect, directly) :-
    needs_agent_intellect(K).
knows(K, singular, sense, directly) :-
    user:has_operation(K, sensation).
knows(K, singular, intellect, by_conversion_to_phantasms) :-
    needs_agent_intellect(K),
    user:has_operation(K, sensation),
    individuation(K, materia_signata).
knows(K, spiritual, intellect, by_analogy) :-
    object_of_intellect(K, proper, quiddity_of_material_things).

%   ----------------------------------------------------------------
%   Thesis XXI.  "Intellectum sequitur, non praecedit, voluntas, quae
%   necessario appetit id quod sibi praesentatur tamquam bonum ex omni
%   parte explens appetitum, sed inter plura bona, quae iudicio mutabili
%   appetenda proponuntur, libere eligit."
%
%   St Thomas, Summa I q.82 a.2: as the intellect adheres of necessity
%   to first principles, the will to the last end; particular goods
%   that have no necessary connection with beatitude it does not will
%   of necessity.

good(beatitude,            fills_every_part).
good(particular_good,      good_in_part).

%!  wills(?Good, ?How)   necessarily or freely (by election).
wills(G, necessarily) :- good(G, fills_every_part).
wills(G, freely)      :- good(G, good_in_part).

%   "Sequitur proinde electio iudicium practicum ultimum; at quod sit
%   ultimum, voluntas efficit."  Intellect and will move each other in
%   different respects (Summa I q.82 a.4): the intellect moves the will
%   as an end, by specifying its act; the will moves the intellect, and
%   every power, as an agent, to exercise.  So the will follows the
%   intellect, and it is the will that makes the last judgment last.

%!  moves(?Mover, ?Moved, ?Respect)
moves(intellect, will,      specification).
moves(will,      intellect, exercise).
moves(will,      last_practical_judgment, exercise).
moves(last_practical_judgment, election, specification).
