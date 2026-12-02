import TensorCore.RTXBlackwell.OMMA_SF_16864_F32_E2M1_E2M1_UE4M3_4X_B16_MXF4NVF4.comb.spec
import TensorCore.Basic.Pipeline

namespace TensorCore.RTXBlackwell.omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4.CycleSpec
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

end TensorCore.RTXBlackwell.omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4.CycleSpec
