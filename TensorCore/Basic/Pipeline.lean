namespace TensorCore.OrderedPipeline

structure Input (X : Type) where
  rst : Bool
  in_valid : Bool
  data : X

structure Output (Y : Type) where
  out_valid : Bool
  d : Y

structure State (P : Type) where
  payload : Nat → P
  valid : Nat → Bool

abbrev SpecState (X : Type) := Nat → Option X

def specStep (s : SpecState X) (i : Input X) : SpecState X :=
  if i.rst then fun _ => none else
    fun
    | 0 => if i.in_valid then some i.data else none
    | j + 1 => s j

def pins (zero : Y) : Option Y → Output Y
  | none => ⟨false, zero⟩
  | some d => ⟨true, d⟩

def specObserve (latency : Nat) (zero : Y) (op : X → Y) (s : SpecState X) : Output Y :=
  pins zero ((s latency).map op)

def payloadStep (capture : X → P) (advance : Nat → P → P) (s : Nat → P) (x : X) : Nat → P
  | 0 => capture x
  | j + 1 => advance j (s j)

/-- Every stage advances on each edge. Reset affects validity. -/
def step (capture : X → P) (advance : Nat → P → P) (s : State P) (i : Input X) : State P :=
  { payload := payloadStep capture advance s.payload i.data
    valid := fun
      | 0 => !i.rst && i.in_valid
      | j + 1 => !i.rst && s.valid j }

def observe (latency : Nat) (zero : Y) (result : P → Y) (s : State P) : Output Y :=
  ⟨s.valid latency, if s.valid latency then result (s.payload latency) else zero⟩

def trace (next : S → X → S) (out : S → Y) (s : S) : List X → List Y
  | [] => []
  | x :: xs =>
    let s' := next s x
    out s' :: trace next out s' xs

def complete (advance : Nat → P → P) (result : P → Y) : Nat → Nat → P → Y
  | 0, _, p => result p
  | n + 1, j, p => complete advance result n (j + 1) (advance j p)

theorem payload_after (capture : X → P) (advance : Nat → P → P) (result : P → Y)
    (s : Nat → P) (inputs : List X) (j : Nat) :
    result ((inputs.foldl (payloadStep capture advance) s) (j + inputs.length)) =
      complete advance result inputs.length j (s j) := by
  induction inputs generalizing s j with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.foldl_cons, List.length_cons, complete]
    rw [show j + (xs.length + 1) = j + 1 + xs.length by omega, ih]
    rfl

def Related (latency : Nat) (advance : Nat → P → P) (result : P → Y) (op : X → Y)
    (r : State P) (s : SpecState X) : Prop :=
  ∀ j ≤ latency,
    (if r.valid j then some (complete advance result (latency - j) j (r.payload j)) else none) =
      (s j).map op

variable {X P Y : Type} {n : Nat} {capture : X → P} {advance : Nat → P → P}
  {result : P → Y} {op : X → Y} {r : State P} {s : SpecState X} {i : Input X} {zero : Y}

theorem reset_related (h : i.rst = true) :
    Related n advance result op (step capture advance r i) (fun _ => none) := by
  intro j hj
  cases j <;> simp [step, h]

theorem step_related
    (correct : ∀ x, complete advance result n 0 (capture x) = op x)
    (h : Related n advance result op r s) :
    Related n advance result op (step capture advance r i) (specStep s i) := by
  cases hr : i.rst with
  | true =>
    simpa [specStep, hr] using
      (reset_related (n := n) (r := r) (capture := capture) (advance := advance)
        (result := result) (op := op) hr)
  | false =>
    intro j hj
    cases j with
    | zero => simp [step, payloadStep, specStep, hr, correct]
    | succ j =>
      have prev := h j (by omega)
      have remaining : n - j = n - (j + 1) + 1 := by omega
      rw [remaining] at prev
      simpa [step, payloadStep, specStep, hr, complete] using prev

theorem observe_related (h : Related n advance result op r s) :
    observe n zero result r = specObserve n zero op s := by
  have hn := h n (Nat.le_refl n)
  simp only [Nat.sub_self, complete] at hn
  rw [specObserve, ← hn]
  cases hv : r.valid n <;> simp [observe, hv, pins]

theorem traces_equal
    (correct : ∀ x, complete advance result n 0 (capture x) = op x)
    (h : Related n advance result op r s) (inputs : List (Input X)) :
    trace (step capture advance) (observe n zero result) r inputs =
      trace specStep (specObserve n zero op) s inputs := by
  induction inputs generalizing r s with
  | nil => rfl
  | cons i inputs ih =>
    have next := step_related (i := i) correct h
    rw [trace, trace, observe_related next, ih next]

def completedRequests (n : Nat) (inputs : List (Input X)) : List X :=
  (trace specStep (fun s => s n) (fun _ => none) inputs).filterMap id

def outputValues (outs : List (Output Y)) : List Y :=
  outs.filterMap fun o => if o.out_valid then some o.d else none

private theorem value_trace (s : SpecState X) (inputs : List (Input X)) :
    outputValues (trace specStep (specObserve n zero op) s inputs) =
      ((trace specStep (fun s => s n) s inputs).filterMap id).map op := by
  induction inputs generalizing s with
  | nil => rfl
  | cons i inputs ih =>
    simp only [outputValues] at ih
    cases h : specStep s i n <;>
      simp [trace, outputValues, specObserve, pins, h, ih]

theorem spec_refines_transactions (inputs : List (Input X)) :
    outputValues (trace specStep (specObserve n zero op) (fun _ => none) inputs) =
      (completedRequests n inputs).map op := value_trace _ _

end TensorCore.OrderedPipeline
