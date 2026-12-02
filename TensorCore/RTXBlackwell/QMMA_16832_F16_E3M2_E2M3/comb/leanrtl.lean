import TensorCore.Arithmetic.T_FDPA
import TensorCore.RTXBlackwell.QMMA_16832_F16_E3M2_E2M3.comb.spec

namespace TensorCore.RTXBlackwell.qmma_16832_f16_e3m2_e2m3.LeanRTL
open TensorCore
open TensorCore.WideMMA

def rtlProfile : WideMMA.Profile := ⟨shape, ⟨8, 3, 2, 0, false⟩, ⟨8, 2, 3, 0, false⟩, ⟨16, 5, 10, 0, false⟩, ⟨16, 5, 10, 0, false⟩, 32, 25, 1003, true, 0, false⟩
abbrev prepareRTL := WideTFDPA.prepareRTL rtlProfile

abbrev fdpaRTL := fdpaPort RTL.arithmetic rtlProfile prepareRTL
abbrev dpaRTL := fdpaRTL
abbrev mmaRTL := WideMMA.mma RTL.arithmetic rtlProfile prepareRTL

end TensorCore.RTXBlackwell.qmma_16832_f16_e3m2_e2m3.LeanRTL
