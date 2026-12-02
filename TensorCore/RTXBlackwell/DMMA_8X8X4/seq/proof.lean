import TensorCore.RTXBlackwell.DMMA_8X8X4.comb.proof
import TensorCore.RTXBlackwell.DMMA_8X8X4.seq.leanrtl

namespace TensorCore.RTXBlackwell.dmma_8x8x4.CycleProof
open TensorCore OrderedPipeline

set_option maxRecDepth 8192
set_option exponentiation.threshold 4096

theorem same_stage_connections : CycleRTL.stages = LeanRTL.stages := rfl
theorem same_matrix_connections : CycleRTL.cells = LeanRTL.cells := rfl

section
attribute [local irreducible] LeanRTL.Arithmetic.fma64

theorem groups_complete (req : TransactionSpec.Request) :
    complete CycleRTL.advance CycleRTL.result CycleSpec.latency 0 (CycleRTL.capture req) =
      TransactionSpec.execute req := by
  rcases req with ⟨a, b, c⟩
  change _ = mmaSpec a b c
  rw [← mma_correct]
  simp only [CycleSpec.latency, complete, CycleRTL.result, LeanRTL.mmaRTL,
    FMA64RTL.mmaUsing]
  apply RTLGeometry.pack_congr
  intro i _
  simp only [CycleRTL.advance, CycleRTL.advanceDot, CycleRTL.capture, same_matrix_connections]
  rcases RTLGeometry.CellAt LeanRTL.cells i with ⟨row, column, carry⟩
  rfl

theorem dot_groups_complete (req : CycleSpec.DotRequest) :
    complete CycleRTL.advanceDot CycleRTL.dotValue CycleSpec.latency 0 (CycleRTL.captureDot req) =
      CycleSpec.dotResult req := by
  rcases req with ⟨a, b, c⟩
  change _ = dpaSpec a b c
  rw [← dpa_correct]
  simp only [CycleSpec.latency, complete, CycleRTL.captureDot, CycleRTL.dotValue,
    CycleRTL.advanceDot, same_stage_connections, LeanRTL.stages, LeanRTL.dpaRTL,
    FMA64RTL.dpaUsing, FMA64RTL.chainUsing, List.foldl_cons, List.foldl_nil] <;> rfl

end

theorem dot_output_after_latency (s : CycleRTL.DotState) (req : CycleSpec.DotRequest)
    (later : List CycleSpec.DotRequest) (h : later.length = CycleSpec.latency) :
    CycleRTL.observeDot ((req :: later).foldl CycleRTL.stepDot s) = CycleSpec.dotResult req := by
  have this := payload_after CycleRTL.captureDot CycleRTL.advanceDot CycleRTL.dotValue
    (CycleRTL.stepDot s req) later 0
  simp only [Nat.zero_add, h, CycleRTL.stepDot, payloadStep] at this
  exact this.trans (dot_groups_complete req)

private theorem valid_next (rst valid : Bool) : CycleRTL.nextValid rst valid = (!rst && valid) := by
  cases rst <;> cases valid <;> rfl

theorem step_matches (s : CycleRTL.State) (i : CycleSpec.Input) :
    CycleRTL.step s i = OrderedPipeline.step CycleRTL.capture CycleRTL.advance s i := by
  simp only [CycleRTL.step, OrderedPipeline.step, valid_next]
  rfl

theorem observe_matches (s : CycleRTL.State) :
    CycleRTL.observe s = OrderedPipeline.observe CycleSpec.latency 0 CycleRTL.result s := by
  unfold CycleRTL.observe OrderedPipeline.observe
  cases s.valid CycleSpec.latency <;> rfl

def Related (r : CycleRTL.State) (s : CycleSpec.State) : Prop :=
  OrderedPipeline.Related CycleSpec.latency CycleRTL.advance CycleRTL.result TransactionSpec.execute r s

theorem step_refines (h : Related r s) : Related (CycleRTL.step r i) (CycleSpec.step s i) := by
  rw [step_matches]
  exact step_related groups_complete h

theorem reset_establishes (r : CycleRTL.State) (i : CycleSpec.Input) (h : i.rst = true) :
    Related (CycleRTL.step r i) CycleSpec.empty := by
  rw [step_matches]
  exact reset_related h

theorem trace_refines (h : Related r s) (inputs : List CycleSpec.Input) :
    CycleRTL.trace r inputs = CycleSpec.trace s inputs := by
  unfold CycleRTL.trace
  rw [funext fun s => funext (step_matches s), funext observe_matches]
  exact traces_equal groups_complete h inputs

theorem trace_refines_after_reset (r : CycleRTL.State) (reset : CycleSpec.Input)
    (h : reset.rst = true) (inputs : List CycleSpec.Input) :
    CycleRTL.trace r (reset :: inputs) = ⟨false, 0⟩ :: CycleSpec.trace CycleSpec.empty inputs := by
  have hr := reset_establishes r reset h
  change CycleRTL.observe (CycleRTL.step r reset) :: CycleRTL.trace (CycleRTL.step r reset) inputs = _
  rw [trace_refines hr, observe_matches, observe_related (zero := 0) hr]
  rfl

theorem transactions_refine_after_reset (r : CycleRTL.State) (reset : CycleSpec.Input)
    (h : reset.rst = true) (inputs : List CycleSpec.Input) :
    outputValues (CycleRTL.trace r (reset :: inputs)) =
      TransactionSpec.trace (CycleSpec.completedRequests inputs) := by
  rw [trace_refines_after_reset r reset h]
  exact CycleSpec.refines_transactions inputs

end TensorCore.RTXBlackwell.dmma_8x8x4.CycleProof
