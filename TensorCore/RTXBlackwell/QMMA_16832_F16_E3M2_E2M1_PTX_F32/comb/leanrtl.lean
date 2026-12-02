import TensorCore.Arithmetic.T_FDPA
import TensorCore.RTXBlackwell.QMMA_16832_F16_E3M2_E2M1_PTX_F32.comb.spec

namespace TensorCore.RTXBlackwell.qmma_16832_f16_e3m2_e2m1_ptx_f32.LeanRTL
open TensorCore
open TensorCore.WideMMA

def rtlProfile : WideMMA.Profile := ⟨shape, ⟨8, 3, 2, 0, false⟩, ⟨8, 2, 1, 2, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 32, 25, 891, false, 0, false⟩
abbrev prepareRTL := WideTFDPA.prepareRTL rtlProfile

abbrev fdpaRTL := fdpaPort RTL.arithmetic rtlProfile prepareRTL
abbrev dpaRTL := fdpaRTL
abbrev mmaRTL := WideMMA.mma RTL.arithmetic rtlProfile prepareRTL

end TensorCore.RTXBlackwell.qmma_16832_f16_e3m2_e2m1_ptx_f32.LeanRTL
