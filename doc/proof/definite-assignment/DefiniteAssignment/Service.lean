/-
Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).

WSO2 LLC. licenses this file to you under the Apache License,
Version 2.0 (the "License"); you may not use this file except
in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied.  See the License for the
specific language governing permissions and limitations
under the License.
-/
import DefiniteAssignment.Class

/-!
# Module initialization with service declarations

`Init.lean` runs the module variable initializers and then the body of the user's `init`. A module can also declare
services, and the compiler builds them between the two (`desugarInitFn` and `buildServiceInitStmts` in
`desugar/desugar.go`). For each `service` declaration, in the order written:

1. the service object is built as a class with no `init` parameters: its field initializers, in the order written,
   then its `init`;
2. each expression after `on` is evaluated, and the `attach` method of the listener it gives is called with the
   service object.

A module variable without an initializer has no value yet, since only the user's `init` assigns it.

`attach` hands the service object to the listener, which can keep it. From then on code that is not known here can
call its methods: `attach` itself, or `gracefulStop`, which nutcracker calls when the user's `init` fails and so
never assigned the variable. The methods handed over are therefore bodies that may run at any later point, as the
body of an anonymous function is. Ballerina code can call only the ordinary methods this way: calling a remote or
resource method needs a `client` object. The listener's native code runs those for a request, which arrives after
`start`, which the runtime calls when every module has initialized. `ServiceUnit.methods` lists the methods that
may run early, and `request_safe_after_init` covers the others.
-/

namespace DA

open VSet

variable {V : Type}

/-- A `service` declaration. Its fields and the body of its `init` have the same meaning as in `ClassUnit`. -/
structure ServiceUnit (V : Type) where
  /-- The field declarations, in the order written. -/
  fields : List (Decl V)
  /-- The body of the service's `init`, which has no parameters. -/
  body : C V
  /-- The methods that may run once the service is attached, each with its parameters: the ordinary methods. -/
  methods : List (List V × C V)
  /-- What `on e₁, e₂` runs: `e₁.attach(service)`, then `e₂.attach(service)`, each a method call whose part is the
  expression. -/
  attach : C V

/-- A module with service declarations, in the order written. -/
structure ModuleUnit (V : Type) extends InitUnit V where
  /-- The service declarations. -/
  services : List (ServiceUnit V)

namespace ServiceUnit

/-- The fields of the service. -/
def vars (s : ServiceUnit V) : List V := s.fields.map (·.v)

/-- The service as a class whose `init` has no parameters. -/
def cls (s : ServiceUnit V) : ClassUnit V := ⟨s.fields, [], s.body⟩

open Classical in
/-- The declaration table inside the service: its own fields are fields of `self`. The table `κ` of the module gives
them the kind `local`, since no code outside the service can name them. -/
noncomputable def kinds (κ : V → VarKind) (s : ServiceUnit V) : V → VarKind :=
  fun v => if v ∈ s.vars then .field else κ v

/-- The methods `ms`, each a body that may run at any point after this one. -/
def handOver : List (List V × C V) → C V
  | [] => .none
  | m :: ms => .sequence (.deferred .methodDefn m.1 m.2) (handOver ms)

/-- **Building a service**, when the variables in `x` have a value: its field initializers and its `init`, as for a
class, whether `init` completes or returns, and then its methods may run. The fields are in scope only here. -/
noncomputable def build (κ : V → VarKind) (s : ServiceUnit V) (x : VSet V) : Gs V :=
  (((Gx (s.kinds κ) s.cls.toC (x \ ofList s.vars)).bind .ret (Gs.leave .normal)).bind .normal
    (Gx (s.kinds κ) (handOver s.methods))).restore s.vars x

/-- **A service declaration**: the service is built, then the `on` expressions are evaluated and it is attached. -/
noncomputable def run (κ : V → VarKind) (s : ServiceUnit V) (x : VSet V) : Gs V :=
  (s.build κ x).bind .normal (Gx κ s.attach)

end ServiceUnit

/-- The service declarations in order, then `K`. -/
noncomputable def runServices (κ : V → VarKind) : List (ServiceUnit V) → (VSet V → Gs V) → VSet V → Gs V
  | [], K, x => K x
  | s :: ss, K, x => (s.run κ x).bind .normal (runServices κ ss K)

/-- **What runs when a module initializes**: the initializers in the order `ds`, the service declarations, and the
body of the user's `init`. -/
noncomputable def ModuleUnit.run (κ : V → VarKind) (m : ModuleUnit V) (ds : List (Decl V)) (x : VSet V) : Gs V :=
  (Gx κ (runAll ds .none) x).bind .normal (runServices κ m.services (Gx κ m.body))

/-- The set a function body of the module starts from, before its parameters: every variable of this module and of
other modules. -/
def functionStart (κ : V → VarKind) : VSet V := initStart κ ∪ moduleVars κ

/-- **The check for a service declaration, from the set `b`.** The service is checked as a class that starts from
`b` without its fields: every read is of an assigned variable, and `init` leaves every field assigned. Each method
that may run early is checked from `b`, the fields and its parameters. The `on` expressions and the calls of `attach`
are checked from `b`, and are expressions, which never return. -/
def CheckedService (κ : V → VarKind) (b : VSet V) (s : ServiceUnit V) : Prop :=
  Checked (rdOf (s.kinds κ)) s.cls.toC (b \ ofList s.vars) ∧
    ofList s.vars ⊆ F s.cls.toC (b \ ofList s.vars) ∧ ofList s.vars ⊆ Fx s.cls.toC (b \ ofList s.vars) .ret ∧
    (∀ m ∈ s.methods, Checked (rdOf (s.kinds κ)) m.2 (((b ∪ ofList s.vars) \ ofList m.1) ∪ ofList m.1)) ∧
    Checked (rdOf κ) s.attach b ∧ ∀ s', Fx s.attach s' .ret = univ

/-- **The two-stage rule for a module with services.** The initializers and the user's `init` pass `TwoStage`, and
each service declaration is checked from the set stage two starts from: of this module's variables, only those with
an initializer. -/
def TwoStageModule (κ : V → VarKind) (m : ModuleUnit V) : Prop :=
  TwoStage κ m.toInitUnit ∧ ∀ s ∈ m.services, CheckedService κ (stage2Set κ m.toInitUnit) s

/-- **Services checked as other code of the module is**, with every module variable assigned. This is what the
compiler does without a rule for services. -/
def ServicesAfterInit (κ : V → VarKind) (m : ModuleUnit V) : Prop :=
  TwoStage κ m.toInitUnit ∧ ∀ s ∈ m.services, CheckedService κ (functionStart κ) s

theorem handOver_safe (κ : V → VarKind) (b x : VSet V) (hx : b ⊆ x) :
    ∀ ms : List (List V × C V), (∀ m ∈ ms, Checked (rdOf κ) m.2 ((b \ ofList m.1) ∪ ofList m.1)) →
      Safe (Gx κ (ServiceUnit.handOver ms) x) ∧ ∀ y, Gx κ (ServiceUnit.handOver ms) x .normal y → y = x
  | [], _ => ⟨Safe.leave x (by decide), fun _ hy => hy.2⟩
  | m :: ms, h => by
    have hrest := handOver_safe κ b x hx ms fun m' hm => h m' (List.mem_cons_of_mem _ hm)
    have hfirst : ∀ y, Gx κ (.deferred .methodDefn m.1 m.2) x .normal y → y = x := by
      intro y hy
      rcases hy with hy | hy
      · exact hy.2
      · exact absurd hy.1 (by decide)
    refine ⟨Safe.bind (checked_safe _ b x hx (h m List.mem_cons_self)) fun y hy => ?_, ?_⟩
    · rw [hfirst y hy]; exact hrest.1
    · rintro y (⟨hne, _⟩ | ⟨y₁, hy₁, hy⟩)
      · exact absurd rfl hne
      · rw [hfirst y₁ hy₁] at hy; exact hrest.2 y hy

theorem handOver_no_ret (κ : V → VarKind) : ∀ (ms : List (List V × C V)) (x y : VSet V),
    ¬ Gx κ (ServiceUnit.handOver ms) x .ret y
  | [], _, _, h => nomatch h.1
  | _ :: ms, _, _, h => by
    rcases h with ⟨_, h | h⟩ | ⟨y₁, _, h⟩
    · exact nomatch h.1
    · exact nomatch h.1
    · exact handOver_no_ret κ ms _ _ h

/-- A `return` in a service's `init` ends the service's `init`, not the module's. -/
theorem build_no_ret (κ : V → VarKind) (s : ServiceUnit V) (x y : VSet V) : ¬ s.build κ x .ret y := by
  rintro ⟨y₁, ⟨_, ⟨hne, _⟩ | ⟨_, _, h⟩⟩ | ⟨_, _, h⟩, _⟩
  · exact hne rfl
  · exact nomatch h.1
  · exact handOver_no_ret _ _ _ _ h

/-- **A checked service declaration is safe** from every state that has the variables of `b`: no read of a variable
with no value while it is built and attached, or when one of its methods runs early. What had a value before it still
has one after it, and it never returns from the module's `init`. -/
theorem service_safe (κ : V → VarKind) (b x : VSet V) (s : ServiceUnit V) (hx : b ⊆ x)
    (hc : CheckedService κ b s) :
    Safe (s.run κ x) ∧ (∀ y, s.run κ x .normal y → x ⊆ y) ∧ ∀ y, s.run κ x .ret y → univ ⊆ y := by
  obtain ⟨hcls, hF, hR, hm, hat, hatr⟩ := hc
  have hd := diff_sub_diff (ofList s.vars) hx
  have hbuilt : ∀ y, ((Gx (s.kinds κ) s.cls.toC (x \ ofList s.vars)).bind .ret (Gs.leave .normal)) .normal y →
      b ∪ ofList s.vars ⊆ y := by
    have key : ∀ e y, ofList s.vars ⊆ Fx s.cls.toC (b \ ofList s.vars) e →
        Gx (s.kinds κ) s.cls.toC (x \ ofList s.vars) e y → b ∪ ofList s.vars ⊆ y := by
      intro e y hf hy v hv
      have hs := Fx_sound (κ := s.kinds κ) s.cls.toC _ _ hd e y hy
      by_cases hvs : v ∈ ofList s.vars
      · exact hs v (hf v hvs)
      · exact hs v (Fx_ext s.cls.toC _ e v ⟨hv.resolve_right hvs, hvs⟩)
    rintro y (⟨_, hy⟩ | ⟨y₁, hy₁, hy⟩)
    · exact key .normal y hF hy
    · rw [hy.2]; exact key .ret y₁ hR hy₁
  have hkeep : ∀ y, ((Gx (s.kinds κ) s.cls.toC (x \ ofList s.vars)).bind .ret (Gs.leave .normal)) .normal y →
      x \ ofList s.vars ⊆ y := by
    have key : ∀ e y, Gx (s.kinds κ) s.cls.toC (x \ ofList s.vars) e y → x \ ofList s.vars ⊆ y := fun e y hy =>
      sub_trans (Fx_ext s.cls.toC _ e) (Fx_sound s.cls.toC _ _ (sub_refl _) e y hy)
    rintro y (⟨_, hy⟩ | ⟨y₁, hy₁, hy⟩)
    · exact key .normal y hy
    · rw [hy.2]; exact key .ret y₁ hy₁
  have hbuild : Safe (s.build κ x) ∧ ∀ y, s.build κ x .normal y → x ⊆ y := by
    refine ⟨Safe.restore _ _ (Safe.bind (Safe.bind (checked_safe _ _ _ hd hcls) fun _ _ => Safe.leave _ (by decide))
      fun y hy => (handOver_safe _ _ y (hbuilt y hy) _ hm).1), ?_⟩
    rintro z ⟨y, hy, rfl⟩ v hv
    rcases hy with ⟨hne, _⟩ | ⟨y₁, hy₁, hy⟩
    · exact absurd rfl hne
    · rw [(handOver_safe _ _ y₁ (hbuilt y₁ hy₁) _ hm).2 y hy]
      by_cases hvs : v ∈ ofList s.vars
      · exact Or.inr ⟨hv, hvs⟩
      · exact Or.inl ⟨hkeep y₁ hy₁ v ⟨hv, hvs⟩, hvs⟩
  refine ⟨Safe.bind hbuild.1 fun y hy => checked_safe s.attach b y (sub_trans hx (hbuild.2 y hy)) hat, ?_, ?_⟩
  · rintro z (⟨hne, _⟩ | ⟨y, hy, hz⟩)
    · exact absurd rfl hne
    · exact sub_trans (hbuild.2 y hy)
        (sub_trans (Fx_ext s.attach y .normal) (Fx_sound s.attach y y (sub_refl _) .normal z hz))
  · rintro z (⟨_, hz⟩ | ⟨y, hy, hz⟩)
    · exact (build_no_ret κ s x z hz).elim
    · have := Fx_sound s.attach y y (sub_refl _) .ret z hz
      rw [hatr] at this
      exact this

/-- An initializer that does not complete leaves the module the same way whatever comes after the initializers. -/
theorem initializers_jump (κ : V → VarKind) (c : C V) (e : Exit) (he : e ≠ .normal) :
    ∀ (ds : List (Decl V)) (x y : VSet V), Gx κ (runAll ds .none) x e y → Gx κ (runAll ds c) x e y
  | [], _, _, h => absurd h.1 he
  | _ :: ds, _, _, h => h.elim Or.inl fun ⟨y₁, h₁, h₂⟩ => Or.inr ⟨y₁, h₁, initializers_jump κ c e he ds y₁ _ h₂⟩

theorem F_initializers (ds : List (Decl V)) : ∀ s : VSet V, s ∪ ofList (initsOf ds) ⊆ F (runAll ds .none) s := by
  induction ds with
  | nil => exact fun s v hv => hv.elim id (fun h => nomatch h)
  | cons d ds ih =>
    intro s
    obtain ⟨v, i⟩ := d
    show _ ⊆ F (.sequence _ (runAll ds .none)) s
    rw [F_sequence]
    refine sub_trans ?_ (ih _)
    cases i with
    | none => exact sub_refl _
    | some e =>
      rw [show F (Decl.run ⟨v, some e⟩) s = F e s ∪ ofList [v] from F_moduleAssign v e s]
      rintro w (hw | hw)
      · exact Or.inl (Or.inl (Fx_ext e s .normal w hw))
      · rcases List.mem_cons.mp hw with rfl | hw
        · exact Or.inl (Or.inr List.mem_cons_self)
        · exact Or.inr hw

/-- Which orders respect direct reads depends only on the declarations, not on the body of `init`. -/
theorem respects_body (u : InitUnit V) (c : C V) :
    ∀ (ds : List (Decl V)) (done : List V), Respects u done ds → Respects ⟨u.decls, c⟩ done ds
  | [], _, _ => trivial
  | _ :: ds, _, h => ⟨h.1, respects_body u c ds _ h.2⟩

/-- **Stage one is enough for the initializers**, whatever follows them: in every valid order they read no variable
with no value, and when they complete the set stage two starts from has a value. They never return. -/
theorem initializers_safe (κ : V → VarKind) (u : InitUnit V) (hc : TwoStage κ u) (ds : List (Decl V))
    (hds : ValidOrder u ds) (x : VSet V) (hx : initStart κ ⊆ x) :
    Safe (Gx κ (runAll ds .none) x) ∧ (∀ y, Gx κ (runAll ds .none) x .normal y → stage2Set κ u ⊆ y) ∧
      ∀ y, Gx κ (runAll ds .none) x .ret y → functionStart κ ⊆ y := by
  have hp : TwoStage κ ⟨u.decls, .panicStmt .none⟩ := by
    refine ⟨hc.1, trivial, fun v _ => ?_, fun v _ => ?_⟩ <;> simp [F, Fx, Fs.bind, Fs.leave] <;> trivial
  have h := twoStage_sound κ ⟨u.decls, .panicStmt .none⟩ hp ds ⟨hds.1, respects_body u _ ds [] hds.2⟩ x hx
  refine ⟨fun y hy => h.1 ⟨y, initializers_jump κ _ _ (by decide) ds x y hy⟩, fun y hy => ?_, fun y hy v hv => ?_⟩
  · refine sub_trans ?_ (Fx_sound (runAll ds .none) _ x hx .normal y hy)
    refine sub_trans (fun v hv => ?_) (F_initializers ds (initStart κ))
    exact hv.elim Or.inl fun hv => Or.inr ((hds.1.filterMap _).mem_iff.mpr hv)
  · rcases hv with hv | hv
    · exact Fx_sound (runAll ds .none) _ x hx .ret y hy v (Fx_ext (runAll ds .none) _ .ret v hv)
    · exact h.2 y (Or.inr (initializers_jump κ _ _ (by decide) ds x y hy)) v hv

/-- The service declarations and the body of the user's `init`, from any state that has the variables stage two
starts from. -/
theorem services_run (κ : V → VarKind) (m : ModuleUnit V) (hc : TwoStageModule κ m) :
    ∀ (ss : List (ServiceUnit V)) (x : VSet V), (∀ s ∈ ss, s ∈ m.services) → stage2Set κ m.toInitUnit ⊆ x →
      SafeEnds (runServices κ ss (Gx κ m.body) x) (functionStart κ) := by
  intro ss
  induction ss with
  | nil =>
    intro x _ hx
    refine ⟨checked_safe m.body _ x hx hc.1.2.1, fun y hy v hv => ?_⟩
    rcases hy with hy | hy
    · exact Fx_sound m.body _ x hx .normal y hy v
        (hv.elim (fun h => Fx_ext m.body _ .normal v (Or.inl h)) (hc.1.2.2.1 v))
    · exact Fx_sound m.body _ x hx .ret y hy v
        (hv.elim (fun h => Fx_ext m.body _ .ret v (Or.inl h)) (hc.1.2.2.2 v))
  | cons s ss ih =>
    intro x hss hx
    have hs := hc.2 s (hss s List.mem_cons_self)
    have h := service_safe κ _ x s hx hs
    have hrest := fun y hy => ih y (fun s' h => hss s' (List.mem_cons_of_mem _ h)) (sub_trans hx (h.2.1 y hy))
    refine ⟨Safe.bind h.1 fun y hy => (hrest y hy).1, ?_⟩
    rintro y ((⟨hne, _⟩ | ⟨y₁, hy₁, hy⟩) | (⟨_, hy⟩ | ⟨y₁, hy₁, hy⟩))
    · exact absurd rfl hne
    · exact (hrest y₁ hy₁).2 y (Or.inl hy)
    · exact fun v _ => h.2.2 y hy v trivial
    · exact (hrest y₁ hy₁).2 y (Or.inr hy)

/-- **The two-stage rule gives definite assignment for a module with services, in every valid order of the
initializers.** No execution of the initializers, the service declarations and `init` reads a variable that has no
value, a method of a service that runs early included, and when `init` completes or returns every module variable
has a value. -/
theorem twoStageModule_sound (κ : V → VarKind) (m : ModuleUnit V) (hc : TwoStageModule κ m) (ds : List (Decl V))
    (hds : ValidOrder m.toInitUnit ds) (x : VSet V) (hx : initStart κ ⊆ x) :
    (¬ ∃ y, m.run κ ds x .unassignedRead y) ∧
      ∀ y, m.run κ ds x .normal y ∨ m.run κ ds x .ret y → functionStart κ ⊆ y := by
  have hi := initializers_safe κ m.toInitUnit hc.1 ds hds x hx
  have hrest := fun y hy => services_run κ m hc m.services y (fun _ h => h) (hi.2.1 y hy)
  refine ⟨fun ⟨y, hy⟩ => Safe.bind hi.1 (fun y hy => (hrest y hy).1) y hy, ?_⟩
  rintro y ((⟨hne, _⟩ | ⟨y₁, hy₁, hy⟩) | (⟨_, hy⟩ | ⟨y₁, hy₁, hy⟩))
  · exact absurd rfl hne
  · exact (hrest y₁ hy₁).2 y (Or.inl hy)
  · exact hi.2.2 y hy
  · exact (hrest y₁ hy₁).2 y (Or.inr hy)

/-- **A method of a service, once the module has initialized.** Checked like any method, from every module variable,
the fields and its parameters `ps`, it reads no variable with no value, since no request arrives before the module's
`init` ends. This is the check of remote and resource methods. -/
theorem request_safe_after_init (κ : V → VarKind) (m : ModuleUnit V) (hc : TwoStageModule κ m)
    (ds : List (Decl V)) (hds : ValidOrder m.toInitUnit ds) (x y : VSet V) (hx : initStart κ ⊆ x)
    (hy : m.run κ ds x .normal y ∨ m.run κ ds x .ret y) (s : ServiceUnit V) (ps : List V) (body : C V)
    (hb : Checked (rdOf (s.kinds κ)) body (functionStart κ ∪ ofList s.vars ∪ ofList ps)) :
    ¬ ReadsUnassigned (s.kinds κ) body (y ∪ ofList s.vars ∪ ofList ps) :=
  no_unassigned_read body _ _
    (union_sub_union _ (union_sub_union _ ((twoStageModule_sound κ m hc ds hds x hx).2 y hy))) hb

/-- **A module without services runs as in `Init.lean`.** -/
theorem run_no_services (κ : V → VarKind) (u : InitUnit V) :
    ∀ (ds : List (Decl V)) (x : VSet V) (e : Exit) (y : VSet V),
      ModuleUnit.run κ ⟨u, []⟩ ds x e y ↔ Gx κ (runAll ds u.body) x e y
  | [], x, e, y => by
    refine ⟨?_, fun h => Or.inr ⟨x, ⟨rfl, rfl⟩, h⟩⟩
    rintro (⟨hne, h⟩ | ⟨y₁, h₁, h⟩)
    · exact absurd h.1 hne
    · rw [h₁.2] at h; exact h
  | d :: ds, x, e, y => by
    have ih := run_no_services κ u ds
    constructor
    · rintro (⟨hne, h | ⟨y₁, h₁, h⟩⟩ | ⟨y₂, ⟨hne, _⟩ | ⟨y₁, h₁, h₂⟩, h⟩)
      · exact Or.inl h
      · exact Or.inr ⟨y₁, h₁, (ih y₁ e y).mp (Or.inl ⟨hne, h⟩)⟩
      · exact absurd rfl hne
      · exact Or.inr ⟨y₁, h₁, (ih y₁ e y).mp (Or.inr ⟨y₂, h₂, h⟩)⟩
    · rintro (⟨hne, h⟩ | ⟨y₁, h₁, h⟩)
      · exact Or.inl ⟨hne, Or.inl ⟨hne, h⟩⟩
      · rcases (ih y₁ e y).mpr h with ⟨hne, h⟩ | ⟨y₂, h₂, h⟩
        · exact Or.inl ⟨hne, Or.inr ⟨y₁, h₁, h⟩⟩
        · exact Or.inr ⟨y₂, Or.inr ⟨y₁, h₁, h₂⟩, h⟩

/-! ## Examples -/

namespace ServiceExample

/-- Two module variables, `port` and `q`, and a field `p` of the service. -/
inductive SV where
  | port
  | q
  | p
  deriving DecidableEq

/-- The declaration table of the module: `p` is a field of the service, which the rest of the module cannot name. -/
def κS : SV → VarKind
  | .p => .local
  | _ => .module

/-- No variable has a value. -/
def noVar : VSet SV := fun _ => False

/-- `1`. -/
def one : C SV := .unchanged .literal

/-- `int port; int q = 1;` -/
def decls : List (Decl SV) := [⟨.port, none⟩, ⟨.q, some one⟩]

/-- `int port; int q = 1; <s> function init() { port = 1; }` -/
def mod (s : ServiceUnit SV) : ModuleUnit SV := ⟨⟨decls, .moduleAssign .port one⟩, [s]⟩

/-- `on new m:Listener(<arg>)`, with an imported listener class. -/
def onImported (arg : C SV) : C SV := .operation .attachImported (.operation .newImported arg)

/-- `service on new m:Listener() { int p = <e>; <ms> }` -/
def withField (e : C SV) (ms : List (List SV × C SV)) : ServiceUnit SV :=
  ⟨[⟨.p, some e⟩], .none, ms, onImported .none⟩

/-- What has a value when the service is built: `q`. -/
def built : VSet SV := noVar ∪ ofList [.q]

theorem start_eq : initStart κS = noVar :=
  funext fun v => propext ⟨fun h => (by cases v <;> rcases h with h | h <;> cases h), fun h => h.elim⟩

theorem port_not_built : ¬ SV.port ∈ built := by
  rintro (h | h)
  · exact h
  · cases h with
    | tail _ h => cases h

/-- The initializers give `q` its value. -/
theorem decls_run : Gx κS (runAll decls .none) noVar .normal built :=
  Or.inr ⟨_, ⟨rfl, rfl⟩, Or.inr ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩, ⟨rfl, rfl⟩⟩⟩

theorem decls_valid (s : ServiceUnit SV) : ValidOrder (mod s).toInitUnit decls :=
  ⟨List.Perm.refl _, (fun _ h => by cases h), (fun _ h _ hw => by cases h; exact hw.elim), trivial⟩

/-- A read of a variable with no value by the service is one by the module. -/
theorem mod_reads (s : ServiceUnit SV) (h : ∃ y, s.run κS built .unassignedRead y) :
    ∃ y, (mod s).run κS decls noVar .unassignedRead y :=
  h.elim fun y h => ⟨y, Or.inr ⟨_, decls_run, Or.inl ⟨by decide, h⟩⟩⟩

/-- The initializers and `init` pass the two-stage rule, which says nothing about the service. -/
theorem mod_twoStage (s : ServiceUnit SV) : TwoStage κS (mod s).toInitUnit := by
  refine ⟨?_, fun _ h => by simp [one, Unchanged.target] at h, ?_, ?_⟩
  · intro d hd e he
    simp only [mod, decls, List.mem_cons, List.not_mem_nil, or_false] at hd
    rcases hd with rfl | rfl
    · cases he
    · cases he
      exact ⟨fun _ h => by simp [Unchanged.target] at h, fun _ => by simp [one, Fx, Fs.leave, Unchanged.target]⟩
  · intro v hv
    show v ∈ F (.moduleAssign .port one) _
    rw [F_moduleAssign]
    cases v with
    | port => exact Or.inr List.mem_cons_self
    | q => exact Or.inl (Fx_ext one _ .normal _ (Or.inr (List.mem_cons_self (a := SV.q) (l := []))))
    | p => rcases hv with h | h | h <;> cases h
  · intro v _
    exact ⟨by simp [one, Fx, Fs.leave, Unchanged.target]; trivial, trivial⟩

/-- Inside the service, code of this module may read `port`. -/
theorem port_here (e : C SV) (ms : List (List SV × C SV)) :
    SV.port ∈ rdOf ((withField e ms).kinds κS) .here := by
  show (withField e ms).kinds κS .port ≠ .local ∧ (withField e ms).kinds κS .port ≠ .field
  simp [ServiceUnit.kinds, ServiceUnit.vars, withField, κS]

/-- `on new m:Listener()` passes from any set, since imported code reads no variable of this module. -/
theorem onImported_ok (s : VSet SV) :
    Checked (rdOf κS) (onImported .none) s ∧ ∀ s', Fx (onImported .none) s' .ret = univ := by
  have hrd : ∀ (t : VSet SV), rdOf κS .imported ⊆ t := fun t v hv => by cases v <;> cases hv
  refine ⟨⟨⟨trivial, fun t ht => ?_⟩, fun t ht => ?_⟩, fun s' => ?_⟩
  · cases ht; exact hrd _
  · cases ht; exact hrd _
  · simp [onImported, Fx, Fs.op, Fs.bind, Fs.leave, Fs.read, Operation.target]
    exact funext fun _ => propext ⟨fun _ => trivial, fun _ => ⟨⟨trivial, trivial⟩, trivial⟩⟩

/-- `withField e ms` passes the check from `b` when `e` does, never returns, and each method passes. -/
theorem withField_checked (b : VSet SV) (e : C SV) (ms : List (List SV × C SV))
    (he : Checked (rdOf ((withField e ms).kinds κS)) e (b \ ofList [.p])) (hret : ∀ s, Fx e s .ret = univ)
    (hm : ∀ m ∈ ms, Checked (rdOf ((withField e ms).kinds κS)) m.2 (((b ∪ ofList [.p]) \ ofList m.1) ∪ ofList m.1)) :
    CheckedService κS b (withField e ms) := by
  refine ⟨⟨he, trivial, trivial⟩, ?_, ?_, hm, (onImported_ok b).1, (onImported_ok b).2⟩
  · intro v hv
    refine Fx_ext (withField e ms).cls.initCall _ .normal v ?_
    show v ∈ F (.fieldAssign .p e) _
    rw [F_fieldAssign]
    exact Or.inr hv
  · intro v _
    simp [withField, ServiceUnit.cls, ServiceUnit.vars, ClassUnit.toC, ClassUnit.initCall, runFields, Decl.runField,
      Fx, Fs.bind, Fs.leave, Fs.restore, hret]
    exact ⟨⟨trivial, trivial⟩, Or.inl ⟨⟨trivial, trivial⟩, fun h => by cases h⟩⟩

/-- A field initializer that reads a variable with no value makes the service do so. -/
theorem withField_reads (e : C SV) (ms : List (List SV × C SV))
    (h : ∃ y, Gx ((withField e ms).kinds κS) e (built \ ofList [.p]) .unassignedRead y) :
    ∃ y, (withField e ms).run κS built .unassignedRead y :=
  h.elim fun _ h => ⟨_, Or.inl ⟨by decide, _, Or.inl ⟨by decide, Or.inl ⟨by decide,
    Or.inl ⟨by decide, Or.inl ⟨by decide, h⟩⟩⟩⟩, rfl⟩⟩

/-! ### A field reads a variable that `init` assigns -/

/-- `int port; int q = 1; service on new m:Listener() { int p = port; } function init() { port = 1; }` -/
def fieldRead : ServiceUnit SV := withField (.moduleRef .port) []

/-- The service reads `port` while it is built, before `init` assigns it. -/
theorem fieldRead_reads_unassigned : ∃ y, (mod fieldRead).run κS decls noVar .unassignedRead y :=
  mod_reads _ (withField_reads _ _ ⟨_, Or.inr ⟨rfl, fun h => port_not_built h.1⟩, rfl⟩)

/-- Checked as other code of the module is, the service passes: `port` counts as assigned. -/
theorem fieldRead_passes_today : ServicesAfterInit κS (mod fieldRead) := by
  refine ⟨mod_twoStage _, fun s hs => ?_⟩
  cases List.mem_singleton.mp hs
  exact withField_checked _ _ _ ⟨Or.inr (Or.inl rfl), fun h => by cases h with | tail _ h => cases h⟩
    (fun _ => by simp [Fx, Fs.read]) (fun _ h => by cases h)
/-- So the two-stage rule rejects it. -/
theorem fieldRead_not_checked : ¬ TwoStageModule κS (mod fieldRead) := fun h =>
  (twoStageModule_sound κS _ h decls (decls_valid _) noVar (start_eq ▸ sub_refl _)).1 fieldRead_reads_unassigned

/-- **Services need a rule of their own.** Checked as other code of the module is, a service whose field reads `port`
passes, and it reads `port` with no value. -/
theorem servicesAfterInit_unsound :
    ServicesAfterInit κS (mod fieldRead) ∧ ∃ y, (mod fieldRead).run κS decls noVar .unassignedRead y :=
  ⟨fieldRead_passes_today, fieldRead_reads_unassigned⟩

/-- A module whose service has a run that reads `port` early is rejected. -/
theorem not_checked_of_reads (s : ServiceUnit SV) (h : ∃ y, s.run κS built .unassignedRead y) :
    ¬ TwoStageModule κS (mod s) := fun hc =>
  (twoStageModule_sound κS _ hc decls (decls_valid _) noVar (start_eq ▸ sub_refl _)).1 (mod_reads s h)

/-- `service on new m:Listener() { int p = q; function show() { _ = q; _ = self.p; } }`, with `int q = 1;`. -/
def initializedRead : ServiceUnit SV :=
  withField (.moduleRef .q) [([], .sequence (.moduleRef .q) (.fieldRef .p))]

/-- **A service may read the module variables that have an initializer**, although `port` has no value yet. -/
theorem initializedRead_checked : TwoStageModule κS (mod initializedRead) := by
  refine ⟨mod_twoStage _, fun s hs => ?_⟩
  cases List.mem_singleton.mp hs
  refine withField_checked _ _ _ ⟨Or.inr List.mem_cons_self, fun h => by cases h with | tail _ h => cases h⟩
    (fun _ => by simp [Fx, Fs.read]) ?_
  intro m hm
  cases List.mem_singleton.mp hm
  exact ⟨Or.inl ⟨Or.inl (Or.inr List.mem_cons_self), fun h => by cases h⟩,
    Or.inl ⟨Or.inr List.mem_cons_self, fun h => by cases h⟩⟩

/-! ### Calls matter too -/

/-- `int p = helper();`, where `helper` is a function of this module. -/
def viaHelper : ServiceUnit SV := withField (.operation .functionCallHere .none) []

/-- **"The service refers only to variables with an initializer" is not enough by itself.** The initializer refers to
no variable, and `helper` has a run that reads `port`. -/
theorem viaHelper_reads_unassigned :
    (∀ v : SV, ¬ SortEdge v (.operation .functionCallHere .none)) ∧
      ∃ y, (mod viaHelper).run κS decls noVar .unassignedRead y :=
  ⟨fun _ h => h, mod_reads _ (withField_reads _ _ ⟨_, Or.inl (Or.inr ⟨_, ⟨rfl, rfl⟩,
    Or.inr ⟨rfl, .port, port_here _ _, fun h => port_not_built h.1⟩, rfl⟩)⟩)⟩

theorem viaHelper_not_checked : ¬ TwoStageModule κS (mod viaHelper) :=
  not_checked_of_reads _ (withField_reads _ _ ⟨_, Or.inl (Or.inr ⟨_, ⟨rfl, rfl⟩,
    Or.inr ⟨rfl, .port, port_here _ _, fun h => port_not_built h.1⟩, rfl⟩)⟩)

/-! ### The methods, the `on` expression and the listener -/

/-- `service on new m:Listener() { int p = 1; function show() { _ = port; } }` -/
def methodRead : ServiceUnit SV := withField one [([], .moduleRef .port)]

/-- `attach`, or `gracefulStop` after a failed `init`, can call `show`, which reads `port` with no value. -/
theorem methodRead_reads_unassigned : ∃ y, methodRead.run κS built .unassignedRead y := by
  refine ⟨_, Or.inl ⟨by decide, _, Or.inr ⟨(built \ ofList [.p]) ∪ ofList [.p], Or.inl ⟨by decide, ?_⟩,
    Or.inl ⟨by decide, Or.inr ⟨rfl, _, sub_refl _, _, ⟨Or.inr ⟨rfl, ?_⟩, rfl⟩, rfl⟩⟩⟩, rfl⟩⟩
  · refine Or.inr ⟨_, Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩, _, Or.inr ⟨_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩, ?_⟩
    funext v
    apply propext
    have hn : ∀ w : SV, ¬ w ∈ ofList ([] : List SV) := fun _ h => by cases h
    exact ⟨fun h => Or.inl ⟨Or.inl ⟨h, hn v⟩, hn v⟩, fun h => h.elim (fun h => h.1.elim (·.1) (fun h => (hn v h).elim))
      (fun h => (hn v h.2).elim)⟩
  · rintro (⟨h | h, _⟩ | h)
    · exact port_not_built h.1
    · cases h with | tail _ h => cases h
    · cases h

/-- **Restricting the fields, `init` and `on` is not enough.** Without its method the service passes, and with it
the module reads `port` with no value. -/
theorem methods_matter :
    TwoStageModule κS (mod { methodRead with methods := [] }) ∧
      ∃ y, (mod methodRead).run κS decls noVar .unassignedRead y := by
  refine ⟨⟨mod_twoStage _, fun s hs => ?_⟩, mod_reads _ methodRead_reads_unassigned⟩
  cases List.mem_singleton.mp hs
  exact withField_checked _ one [] (fun _ h => by simp [one, Unchanged.target] at h)
    (fun _ => by simp [one, Fx, Fs.leave, Unchanged.target]) (fun _ h => by cases h)

theorem methodRead_not_checked : ¬ TwoStageModule κS (mod methodRead) :=
  not_checked_of_reads _ methodRead_reads_unassigned

/-- `service on new m:Listener(port) { }` -/
def onRead : ServiceUnit SV := ⟨[], .none, [], onImported (.moduleRef .port)⟩

/-- The `on` expression is evaluated before `init` runs, so it is rejected. -/
theorem onRead_not_checked : ¬ TwoStageModule κS (mod onRead) := fun h => by
  have := (h.2 _ List.mem_cons_self).2.2.2.2.1.1.1
  rcases this with h | h
  · rcases h with h | h <;> cases h
  · cases h with | tail _ h => cases h

/-- `service on new Lst() { }`, with a listener class of this module. -/
def hereListener : ServiceUnit SV := ⟨[], .none, [], .operation .attachHere (.operation .newHere .none)⟩

/-- **A listener class of this module needs every module variable to have an initializer**: its `init` and `attach`
are code of this module. -/
theorem hereListener_not_checked : ¬ TwoStageModule κS (mod hereListener) := fun h => by
  have := (h.2 _ List.mem_cons_self).2.2.2.2.1.1.2 .here rfl .port ⟨(by decide), (by decide)⟩
  rcases this with h | h
  · rcases h with h | h <;> cases h
  · cases h with | tail _ h => cases h

/-! ### `start` called in the user's `init` -/

/-- `int port; int q = 1; service on l { remote function get() { _ = port; } }
function init() { <call>; port = 1; }`, where `call` is `l.start()` and `l` has an imported class. -/
def startsEarly (call : Operation) : ModuleUnit SV :=
  ⟨⟨decls, .sequence (.operation call .none) (.moduleAssign .port one)⟩, [withField one []]⟩

/-- **`l.start()` is more than a call of imported code.** Taken as one, here a call of an imported function, the
module passes. But a request can arrive as soon as it runs, and the remote method, checked as a method body, then reads
`port` with no value. -/
theorem startsEarly_imported_passes :
    TwoStageModule κS (startsEarly .functionCallImported) ∧
      ReadsUnassigned κS (.moduleRef .port) built := by
  refine ⟨⟨⟨(mod_twoStage fieldRead).1, ⟨⟨trivial, fun t ht v hv => ?_⟩, fun _ h => by
    simp [one, Unchanged.target] at h⟩, ?_, ?_⟩, fun s hs => ?_⟩, ⟨_, Or.inr ⟨rfl, port_not_built⟩, rfl⟩⟩
  · cases ht; cases v <;> cases hv
  · intro v hv
    show v ∈ F (.sequence _ (.moduleAssign .port one)) _
    rw [F_sequence]
    rw [F_moduleAssign]
    cases v with
    | port => exact Or.inr List.mem_cons_self
    | q => exact Or.inl (Fx_ext one _ .normal _ (Fx_ext (.operation .functionCallImported .none) _ .normal _
        (Or.inr (List.mem_cons_self (a := SV.q) (l := [])))))
    | p => rcases hv with h | h | h <;> cases h
  · intro v _
    simp [startsEarly, one, Fx, Fs.op, Fs.bind, Fs.leave, Fs.read, Operation.target, Unchanged.target]
    exact ⟨⟨trivial, trivial⟩, trivial, trivial⟩
  · cases List.mem_singleton.mp hs
    exact withField_checked _ one [] (fun _ h => by simp [one, Unchanged.target] at h)
      (fun _ => by simp [one, Fx, Fs.leave, Unchanged.target]) (fun _ h => by cases h)

/-- **The rule rejects the module**: the target of a method call is not known, so `l.start()` needs every module
variable assigned. -/
theorem startsEarly_not_checked : ¬ TwoStageModule κS (startsEarly .methodCallExpr) := fun h => by
  have := h.1.2.1.1.2 .unknown rfl .port ⟨(by decide), (by decide)⟩
  rcases this with h | h
  · rcases h with h | h <;> cases h
  · cases h with | tail _ h => cases h

end ServiceExample

end DA
