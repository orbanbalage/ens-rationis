/*  metaphysics/arguments.pl -- demonstrations of the theses as
    syllogisms, run through the prover of the Logic.

    Each argument states its premisses as prop/3 over neutral IDs, as
    Hugon or St Thomas states them, and names the proposition it
    concludes.  prover:proves/3 finds the proof as moods and
    conversions, and render:render_proof/3 prints it in Latin or
    English.  The rules of the other metaphysics modules reach the same
    conclusions by another road; the tests check that the two agree.

    argument(Id, Thesis, Source, Premisses, Conclusion)
*/

:- encoding(utf8).

:- module(arguments,
          [ argument/5,            % ?Id, ?Thesis, ?Source, ?Premisses, ?Conclusion
            demonstrate/3,         % ?Id, -Proof, -Mood
            show_argument/3        % +Id, +Lang, -Lines
          ]).

:- use_module(library(lists)).
:- use_module(kb(logic/prover)).
:- use_module(kb(core/render)).

%   Thesis I.  Effatum I applied to creatures (Hugon, p. 281: "Cum autem
%   actus purus sit solus Deus, liquet omne ens creatum esse mutabile,
%   ex potentia et actu compositum").
argument(creature_composite, thesis(1),
         hugon(metaphysica, loc(ontologia, tr(1), q(2), a(2)), page(281)),
         [ effatum_1-prop(a, mutable_being, potency_act_composite),
           summa_i_9_2-prop(a, creature, mutable_being) ],
         prop(a, creature, potency_act_composite)).

%   Thesis III.  Hugon's first argument for the real distinction
%   (p. 309), with the proof of its minor.
argument(real_distinction, thesis(3),
         hugon(metaphysica, loc(ontologia, tr(1), q(3), a(3)), page(309)),
         [ major-prop(e, created_esse, pure_act),
           minor_major-prop(a, irreceived_act, pure_act),
           minor_minor-prop(a, esse_identical_with_essence, irreceived_act) ],
         prop(e, created_esse, esse_identical_with_essence)).

%   Thesis III.  Hugon's third argument (p. 310): act is limited only by
%   potency (effatum IX); esse not distinct from essence is received in
%   no potency; created esse is limited.
argument(limited_esse, thesis(3),
         hugon(metaphysica, loc(ontologia, tr(1), q(3), a(3)), page(310)),
         [ effatum_9-prop(a, limited_act, received_act),
           unreceived-prop(e, esse_identical_with_essence, received_act),
           finite-prop(a, created_esse, limited_act) ],
         prop(e, created_esse, esse_identical_with_essence)).

%   Thesis III.  God is not composite: subsistent esse can have nothing
%   added to it (Summa I q.3 a.6, after Boethius: "ipsum esse nihil
%   aliud adiunctum habere potest"); God is his esse (I q.3 a.4).
argument(god_simple, thesis(3),
         aquinas(summa_theologiae, part(1), q(3), a(7)),
         [ boethius-prop(e, subsistent_esse, composite),
           summa_i_3_4-prop(a, god, subsistent_esse) ],
         prop(e, god, composite)).

%   Thesis XI.  Summa I q.50 a.4: "Ea enim quae conveniunt specie et
%   differunt numero, conveniunt in forma, et distinguuntur materialiter.
%   Si ergo Angeli non sunt compositi ex materia et forma ... impossibile
%   sit esse duos Angelos unius speciei."
argument(angels_not_conspecific, thesis(11),
         aquinas(summa_theologiae, part(1), q(50), a(4)),
         [ summa_i_50_4-prop(a, conspecific_individual, material_composite),
           thesis_7-prop(e, angel, material_composite) ],
         prop(e, angel, conspecific_individual)).

%   Thesis XIV.  Summa I q.75 a.3: "similiter enim unumquodque habet
%   esse et operationem"; the sensitive soul has no operation of its own.
argument(sensitive_soul_not_subsistent, thesis(14),
         aquinas(summa_theologiae, part(1), q(75), a(3)),
         [ esse_and_operation-prop(a, subsistent_form, per_se_operating_form),
           sense_organic-prop(e, sensitive_soul, per_se_operating_form) ],
         prop(e, sensitive_soul, subsistent_form)).

%   Thesis XV.  Summa I q.75 a.2 and a.6.
argument(rational_soul_incorruptible, thesis(15),
         aquinas(summa_theologiae, part(1), q(75), a(6)),
         [ summa_i_75_2-prop(a, per_se_operating_form, subsistent_form),
           intellect_inorganic-prop(a, rational_soul, per_se_operating_form),
           summa_i_75_6-prop(a, subsistent_form, incorruptible) ],
         prop(a, rational_soul, incorruptible)).

%   Thesis XXIV.  Summa I q.45 a.5: being, the most universal effect, is
%   the proper effect of the first and most universal cause.
argument(creative_power_incommunicable, thesis(24),
         aquinas(summa_theologiae, part(1), q(45), a(5)),
         [ summa_i_45_5-prop(a, creative_power, power_over_being_as_being),
           finite-prop(e, finite_power, power_over_being_as_being) ],
         prop(e, finite_power, creative_power)).

%!  demonstrate(?Id, -Proof, -Mood) is nondet.
%   Mood is the mood of the last step.
demonstrate(Id, Proof, Mood) :-
    argument(Id, _, _, KB, Goal),
    proves(KB, Goal, Proof),
    last_mood(Proof, Mood).

last_mood(proof(_, syllogism(M, _, _)), M) :- !.
last_mood(proof(_, conversion(K, _)), conversion(K)) :- !.
last_mood(proof(_, subalternation(_)), subalternation) :- !.
last_mood(proof(_, given(_)), given).

%!  show_argument(+Id, +Lang, -Lines) is semidet.
show_argument(Id, Lang, Lines) :-
    demonstrate(Id, Proof, _),
    render_proof(Proof, Lang, Lines).
