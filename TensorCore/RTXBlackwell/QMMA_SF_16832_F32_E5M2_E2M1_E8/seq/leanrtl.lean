import TensorCore.Arithmetic.ST_FDPA
import TensorCore.RTXBlackwell.QMMA_SF_16832_F32_E5M2_E2M1_E8.seq.spec

namespace TensorCore.RTXBlackwell.qmma_sf_16832_f32_e5m2_e2m1_e8.CycleRTL
open TensorCore
open TensorCore.WideMMA

def rtlProfile : WideMMA.Profile := ⟨shape, ⟨8, 5, 2, 0, false⟩, ⟨8, 2, 1, 2, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 32, 25, 891, false, 32, false⟩
abbrev prepareRTL := STFDPA.prepareRTL rtlProfile

abbrev dotStep := Pipeline.dotStep RTL.arithmetic rtlProfile prepareRTL
abbrev capture := TensorCore.WideMMA.Pipeline.capture rtlProfile
abbrev advance := Pipeline.advance RTL.arithmetic rtlProfile prepareRTL
abbrev result := TensorCore.WideMMA.Pipeline.result rtlProfile
abbrev step := TensorCore.OrderedPipeline.step capture advance
abbrev observe := TensorCore.OrderedPipeline.observe 3 0 result

end TensorCore.RTXBlackwell.qmma_sf_16832_f32_e5m2_e2m1_e8.CycleRTL
