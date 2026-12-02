import TensorCore.Arithmetic.T_FDPA
import TensorCore.RTXBlackwell.QMMA_16832_F16_E5M2_E5M2_F8F6F4.comb.spec

namespace TensorCore.RTXBlackwell.qmma_16832_f16_e5m2_e5m2_f8f6f4.LeanRTL
open TensorCore
open TensorCore.WideMMA

def rtlProfile : WideMMA.Profile := ⟨shape, ⟨8, 5, 2, 0, false⟩, ⟨8, 5, 2, 0, false⟩, ⟨16, 5, 10, 0, false⟩, ⟨16, 5, 10, 0, false⟩, 32, 25, 1003, true, 0, false⟩
abbrev prepareRTL := WideTFDPA.prepareRTL rtlProfile

abbrev fdpaRTL := fdpaPort RTL.arithmetic rtlProfile prepareRTL
abbrev dpaRTL := fdpaRTL
abbrev mmaRTL := WideMMA.mma RTL.arithmetic rtlProfile prepareRTL

end TensorCore.RTXBlackwell.qmma_16832_f16_e5m2_e5m2_f8f6f4.LeanRTL
