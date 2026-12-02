import TensorCore.RTXBlackwell.QMMA_16832_F16_E4M3_E2M3_PTX_F32.comb.spec
import TensorCore.Basic.Pipeline

namespace TensorCore.RTXBlackwell.qmma_16832_f16_e4m3_e2m3_ptx_f32.CycleSpec
open TensorCore
open TensorCore.WideMMA
open OrderedPipeline

abbrev CycleRequest := Request profile
abbrev Input := OrderedPipeline.Input CycleRequest
abbrev Output := OrderedPipeline.Output (Tile shape 32)
abbrev State := SpecState CycleRequest

def latency : Nat := 3
abbrev dotResult := dotExecute profile prepareSpec

def empty : State := fun _ => none
abbrev step := specStep (X := CycleRequest)
abbrev observe := specObserve latency 0 (WideMMA.execute profile prepareSpec)
abbrev trace := OrderedPipeline.trace step observe
abbrev completedRequests := OrderedPipeline.completedRequests (X := CycleRequest) latency

theorem refines_transactions (inputs : List Input) :
    outputValues (trace empty inputs) = (completedRequests inputs).map (WideMMA.execute profile prepareSpec) :=
  spec_refines_transactions inputs

end TensorCore.RTXBlackwell.qmma_16832_f16_e4m3_e2m3_ptx_f32.CycleSpec
