import TensorCore.Arithmetic.T_FDPA
import TensorCore.RTXBlackwell.QMMA_16832_F16_E2M3_E2M3_PTX_F32.seq.spec

namespace TensorCore.RTXBlackwell.qmma_16832_f16_e2m3_e2m3_ptx_f32.CycleRTL
open TensorCore
open TensorCore.WideMMA

def rtlProfile : WideMMA.Profile := ⟨shape, ⟨8, 2, 3, 0, false⟩, ⟨8, 2, 3, 0, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 32, 25, 891, false, 0, false⟩
abbrev prepareRTL := WideTFDPA.prepareRTL rtlProfile

abbrev dotStep := Pipeline.dotStep RTL.arithmetic rtlProfile prepareRTL
abbrev capture := TensorCore.WideMMA.Pipeline.capture rtlProfile
abbrev advance := Pipeline.advance RTL.arithmetic rtlProfile prepareRTL
abbrev result := TensorCore.WideMMA.Pipeline.result rtlProfile
abbrev step := TensorCore.OrderedPipeline.step capture advance
abbrev observe := TensorCore.OrderedPipeline.observe 3 0 result

end TensorCore.RTXBlackwell.qmma_16832_f16_e2m3_e2m3_ptx_f32.CycleRTL
