import TensorCore.Arithmetic.GST_FDPA
import TensorCore.RTXBlackwell.OMMA_SF_16864_F32_E2M1_E2M1_UE4M3_4X_B16_MXF4NVF4.comb.spec

namespace TensorCore.RTXBlackwell.omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4.LeanRTL
open TensorCore
open TensorCore.WideMMA

def rtlProfile : WideMMA.Profile := ⟨shape, ⟨4, 2, 1, 0, false⟩, ⟨4, 2, 1, 0, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 64, 35, 885, false, 16, true⟩
abbrev prepareRTL := GSTFDPA.prepareRTL rtlProfile

abbrev fdpaRTL := fdpaPort RTL.arithmetic rtlProfile prepareRTL
abbrev dpaRTL := fdpaRTL
abbrev mmaRTL := WideMMA.mma RTL.arithmetic rtlProfile prepareRTL

end TensorCore.RTXBlackwell.omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4.LeanRTL
