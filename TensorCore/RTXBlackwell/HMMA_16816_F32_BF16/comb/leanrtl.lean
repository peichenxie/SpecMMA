import TensorCore.Arithmetic.T_FDPA
import TensorCore.RTXBlackwell.HMMA_16816_F32_BF16.comb.spec

namespace TensorCore.RTXBlackwell.hmma_16816_f32_bf16.LeanRTL
open TensorCore
open TensorCore.WideMMA

def rtlProfile : WideMMA.Profile := ⟨shape, ⟨16, 8, 7, 0, false⟩, ⟨16, 8, 7, 0, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 16, 25, 891, false, 0, false⟩
abbrev prepareRTL := WideTFDPA.prepareRTL rtlProfile

abbrev fdpaRTL := fdpaPort RTL.arithmetic rtlProfile prepareRTL
abbrev dpaRTL := fdpaRTL
abbrev mmaRTL := WideMMA.mma RTL.arithmetic rtlProfile prepareRTL

end TensorCore.RTXBlackwell.hmma_16816_f32_bf16.LeanRTL
