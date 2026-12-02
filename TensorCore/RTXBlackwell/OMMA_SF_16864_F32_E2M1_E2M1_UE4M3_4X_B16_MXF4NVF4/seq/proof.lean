import TensorCore.RTXBlackwell.OMMA_SF_16864_F32_E2M1_E2M1_UE4M3_4X_B16_MXF4NVF4.comb.proof
import TensorCore.RTXBlackwell.OMMA_SF_16864_F32_E2M1_E2M1_UE4M3_4X_B16_MXF4NVF4.seq.leanrtl

namespace TensorCore.RTXBlackwell.omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4.CycleProof
open TensorCore
open TensorCore.WideMMA
open OrderedPipeline

abbrev RTLState := OrderedPipeline.State (Pipeline.Payload profile)
abbrev related := Related 3 CycleRTL.advance CycleRTL.result (WideMMA.execute profile prepareSpec)
abbrev rtlTrace := OrderedPipeline.trace CycleRTL.step CycleRTL.observe

theorem dot_output_after_latency (r : Pipeline.DotState profile) (x y z w : DotRequest profile) :
    (CycleRTL.dotStep (CycleRTL.dotStep (CycleRTL.dotStep (CycleRTL.dotStep r x) y) z) w).d =
      CycleSpec.dotResult x :=
  Pipeline.dot_after_latency profile preparation_matches r x y z w

theorem step_refines {r : RTLState} {s : CycleSpec.State} (i : CycleSpec.Input)
    (h : related r s) : related (CycleRTL.step r i) (CycleSpec.step s i) :=
  step_related (Pipeline.completes profile preparation_matches) h

theorem reset_establishes (r : RTLState) (i : CycleSpec.Input) (h : i.rst = true) :
    related (CycleRTL.step r i) CycleSpec.empty :=
  reset_related h

theorem trace_refines {r : RTLState} {s : CycleSpec.State} (h : related r s)
    (inputs : List CycleSpec.Input) : rtlTrace r inputs = CycleSpec.trace s inputs :=
  traces_equal (Pipeline.completes profile preparation_matches) h inputs

theorem trace_refines_after_reset (r : RTLState) (i : CycleSpec.Input) (h : i.rst = true)
    (inputs : List CycleSpec.Input) :
    rtlTrace r (i :: inputs) = ⟨false, 0⟩ :: CycleSpec.trace CycleSpec.empty inputs := by
  have hr := reset_establishes r i h
  change CycleRTL.observe (CycleRTL.step r i) :: rtlTrace (CycleRTL.step r i) inputs = _
  have ho : CycleRTL.observe (CycleRTL.step r i) = CycleSpec.observe CycleSpec.empty :=
    observe_related hr
  rw [trace_refines hr, ho]
  rfl

theorem transactions_refine_after_reset (r : RTLState) (i : CycleSpec.Input) (h : i.rst = true)
    (inputs : List CycleSpec.Input) :
    outputValues (rtlTrace r (i :: inputs)) =
      (CycleSpec.completedRequests inputs).map (WideMMA.execute profile prepareSpec) := by
  rw [trace_refines_after_reset r i h inputs]
  exact CycleSpec.refines_transactions inputs

end TensorCore.RTXBlackwell.omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4.CycleProof
