import TensorCore.Arithmetic.ST_FDPA
import TensorCore.RTXBlackwell.QMMA_SF_16832_F32_E5M2_E2M3_E8.comb.spec

namespace TensorCore.RTXBlackwell.qmma_sf_16832_f32_e5m2_e2m3_e8.LeanRTL
open TensorCore
open TensorCore.WideMMA

def rtlProfile : WideMMA.Profile := ⟨shape, ⟨8, 5, 2, 0, false⟩, ⟨8, 2, 3, 0, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 32, 25, 891, false, 32, false⟩
abbrev prepareRTL := STFDPA.prepareRTL rtlProfile

abbrev fdpaRTL := fdpaPort RTL.arithmetic rtlProfile prepareRTL
abbrev dpaRTL := fdpaRTL
abbrev mmaRTL := WideMMA.mma RTL.arithmetic rtlProfile prepareRTL

end TensorCore.RTXBlackwell.qmma_sf_16832_f32_e5m2_e2m3_e8.LeanRTL
