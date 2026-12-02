import TensorCore.Arithmetic.T_FDPA
import TensorCore.RTXBlackwell.QMMA_16832_F16_E3M2_E2M1.seq.spec

namespace TensorCore.RTXBlackwell.qmma_16832_f16_e3m2_e2m1.CycleRTL
open TensorCore
open TensorCore.WideMMA

def rtlProfile : WideMMA.Profile := ⟨shape, ⟨8, 3, 2, 0, false⟩, ⟨8, 2, 1, 2, false⟩, ⟨16, 5, 10, 0, false⟩, ⟨16, 5, 10, 0, false⟩, 32, 25, 1003, true, 0, false⟩
abbrev prepareRTL := WideTFDPA.prepareRTL rtlProfile

abbrev dotStep := Pipeline.dotStep RTL.arithmetic rtlProfile prepareRTL
abbrev capture := TensorCore.WideMMA.Pipeline.capture rtlProfile
abbrev advance := Pipeline.advance RTL.arithmetic rtlProfile prepareRTL
abbrev result := TensorCore.WideMMA.Pipeline.result rtlProfile
abbrev step := TensorCore.OrderedPipeline.step capture advance
abbrev observe := TensorCore.OrderedPipeline.observe 3 0 result

end TensorCore.RTXBlackwell.qmma_16832_f16_e3m2_e2m1.CycleRTL
