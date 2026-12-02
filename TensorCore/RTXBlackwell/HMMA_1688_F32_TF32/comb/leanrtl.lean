import TensorCore.Arithmetic.T_FDPA
import TensorCore.RTXBlackwell.HMMA_1688_F32_TF32.comb.spec

namespace TensorCore.RTXBlackwell.hmma_1688_f32_tf32.LeanRTL
open TensorCore
open TensorCore.WideMMA

def rtlProfile : WideMMA.Profile := ⟨shape, ⟨32, 8, 10, 13, false⟩, ⟨32, 8, 10, 13, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 8, 25, 891, false, 0, false⟩
abbrev prepareRTL := WideTFDPA.prepareRTL rtlProfile

abbrev fdpaRTL := fdpaPort RTL.arithmetic rtlProfile prepareRTL
abbrev dpaRTL := fdpaRTL
abbrev mmaRTL := WideMMA.mma RTL.arithmetic rtlProfile prepareRTL

end TensorCore.RTXBlackwell.hmma_1688_f32_tf32.LeanRTL
