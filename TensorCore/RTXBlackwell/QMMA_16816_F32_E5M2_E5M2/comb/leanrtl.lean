import TensorCore.Arithmetic.T_FDPA
import TensorCore.RTXBlackwell.QMMA_16816_F32_E5M2_E5M2.comb.spec

namespace TensorCore.RTXBlackwell.qmma_16816_f32_e5m2_e5m2.LeanRTL
open TensorCore
open TensorCore.WideMMA

def rtlProfile : WideMMA.Profile := ⟨shape, ⟨8, 5, 2, 0, false⟩, ⟨8, 5, 2, 0, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 16, 25, 891, false, 0, false⟩
abbrev prepareRTL := WideTFDPA.prepareRTL rtlProfile

abbrev fdpaRTL := fdpaPort RTL.arithmetic rtlProfile prepareRTL
abbrev dpaRTL := fdpaRTL
abbrev mmaRTL := WideMMA.mma RTL.arithmetic rtlProfile prepareRTL

end TensorCore.RTXBlackwell.qmma_16816_f32_e5m2_e5m2.LeanRTL
