import TensorCore.Arithmetic.T_FDPA
import TensorCore.RTXBlackwell.QMMA_16816_F32_E5M2_E5M2.seq.spec

namespace TensorCore.RTXBlackwell.qmma_16816_f32_e5m2_e5m2.CycleRTL
open TensorCore
open TensorCore.WideMMA

def rtlProfile : WideMMA.Profile := ⟨shape, ⟨8, 5, 2, 0, false⟩, ⟨8, 5, 2, 0, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 16, 25, 891, false, 0, false⟩
abbrev prepareRTL := WideTFDPA.prepareRTL rtlProfile

abbrev dotStep := Pipeline.dotStep RTL.arithmetic rtlProfile prepareRTL
abbrev capture := TensorCore.WideMMA.Pipeline.capture rtlProfile
abbrev advance := Pipeline.advance RTL.arithmetic rtlProfile prepareRTL
abbrev result := TensorCore.WideMMA.Pipeline.result rtlProfile
abbrev step := TensorCore.OrderedPipeline.step capture advance
abbrev observe := TensorCore.OrderedPipeline.observe 3 0 result

end TensorCore.RTXBlackwell.qmma_16816_f32_e5m2_e5m2.CycleRTL
