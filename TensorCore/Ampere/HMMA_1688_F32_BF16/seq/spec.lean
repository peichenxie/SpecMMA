import TensorCore.Ampere.HMMA_1688_F32_BF16.comb.spec

namespace TensorCore.Ampere.hmma_1688_f32_bf16
open TensorCore

namespace TransactionSpec

abbrev Request := A shape 16 × B shape 16 × Tile shape 32

def trace (requests : List Request) : List (Tile shape 32) :=
  requests.map (fun (a, b, c) => mmaSpec a b c)

end TransactionSpec

namespace CycleSpec

structure Input where
  rst : Bool
  in_valid : Bool
  a : A shape 16
  b : B shape 16
  c : Tile shape 32

structure Output where
  out_valid : Bool
  d : Tile shape 32
  deriving DecidableEq

structure State where
  pending0 : Option (Tile shape 32)
  pending1 : Option (Tile shape 32)
  pending2 : Option (Tile shape 32)
  result : Option (Tile shape 32)

def empty : State := ⟨none, none, none, none⟩

def step (s : State) (i : Input) : State :=
  if i.rst then empty
  else ⟨if i.in_valid then some (mmaSpec i.a i.b i.c) else none,
        s.pending0, s.pending1, s.pending2⟩

def observe (s : State) : Output :=
  match s.result with
  | none => ⟨false, 0⟩
  | some d => ⟨true, d⟩

def trace (s : State) : List Input → List Output
  | [] => []
  | i :: is =>
    let next := step s i
    observe next :: trace next is

private def completes (i j k l : Input) : Bool :=
  !i.rst && i.in_valid && !j.rst && !k.rst && !l.rst

private def completesIn (i : Input) : List Input → Bool
  | j :: k :: l :: _ => completes i j k l
  | _ => false

def completedRequests : List Input → List TransactionSpec.Request
  | [] => []
  | i :: is =>
    (if completesIn i is then [(i.a, i.b, i.c)] else []) ++ completedRequests is

def outputValue (o : Output) : Option (Tile shape 32) :=
  if o.out_valid then some o.d else none

abbrev outputValues (outs : List Output) := outs.filterMap outputValue

private theorem output_after_three (s : State) (i j k l : Input) :
    observe (step (step (step (step s i) j) k) l) =
      if completes i j k l then ⟨true, mmaSpec i.a i.b i.c⟩ else ⟨false, 0⟩ := by
  cases hi : i.rst <;> cases hv : i.in_valid <;> cases hj : j.rst <;>
    cases hk : k.rst <;> cases hl : l.rst <;>
    simp [step, observe, empty, completes, hi, hv, hj, hk, hl]

private theorem dropped_trace_refines (s : State) (inputs : List Input) :
    outputValues ((trace s inputs).drop 3) = TransactionSpec.trace (completedRequests inputs) := by
  induction inputs generalizing s with
  | nil => rfl
  | cons i inputs ih =>
    cases inputs with
    | nil => rfl
    | cons j inputs =>
      cases inputs with
      | nil => rfl
      | cons k inputs =>
        cases inputs with
        | nil => rfl
        | cons l rest =>
          let s₄ := step (step (step (step s i) j) k) l
          have tail := ih (step s i)
          change outputValues (trace s₄ rest) =
            TransactionSpec.trace (completedRequests (j :: k :: l :: rest)) at tail
          change outputValues (observe s₄ :: trace s₄ rest) =
            TransactionSpec.trace
              ((if completes i j k l then [(i.a, i.b, i.c)] else []) ++
                completedRequests (j :: k :: l :: rest))
          rw [show observe s₄ = _ from output_after_three s i j k l]
          cases completes i j k l <;> simp [outputValue, TransactionSpec.trace] <;> exact tail

private theorem initial_bubbles (inputs : List Input) :
    outputValues (trace empty inputs) = outputValues ((trace empty inputs).drop 3) := by
  cases inputs with
  | nil => rfl
  | cons i inputs =>
    cases inputs with
    | nil => cases h : i.rst <;> simp [trace, step, observe, empty, outputValue, h]
    | cons j inputs =>
      cases inputs with
      | nil =>
        cases hi : i.rst <;> cases hj : j.rst <;>
          simp [trace, step, observe, empty, outputValue, hi, hj]
      | cons k rest =>
        cases hi : i.rst <;> cases hj : j.rst <;> cases hk : k.rst <;>
          simp [trace, step, observe, empty, outputValue, hi, hj, hk]

theorem refines_transactions (inputs : List Input) :
    outputValues (trace empty inputs) = TransactionSpec.trace (completedRequests inputs) := by
  rw [initial_bubbles]
  exact dropped_trace_refines empty inputs

abbrev FDPARequest := BitVec 128 × BitVec 128 × BitVec 32

def completedFDPA : List FDPARequest → List (BitVec 32)
  | (a, b, c) :: j :: k :: rest => fdpaSpec a b c :: completedFDPA (j :: k :: rest)
  | _ => []

end CycleSpec
end TensorCore.Ampere.hmma_1688_f32_bf16
