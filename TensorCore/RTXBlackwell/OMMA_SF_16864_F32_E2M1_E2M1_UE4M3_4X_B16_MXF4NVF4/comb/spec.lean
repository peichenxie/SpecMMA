import TensorCore.Arithmetic.GST_FDPA

namespace TensorCore.RTXBlackwell.omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4
open TensorCore
open TensorCore.WideMMA

def shape : Shape := ⟨16, 8, 64⟩
def profile : WideMMA.Profile := ⟨shape, ⟨4, 2, 1, 0, false⟩, ⟨4, 2, 1, 0, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 64, 35, 885, false, 16, true⟩

abbrev prepareSpec := GSTFDPA.prepare profile
abbrev dotSpec := fdpaPort reference profile prepareSpec
abbrev fdpaSpec := dotSpec
abbrev dpaSpec := dotSpec
abbrev mmaSpec := WideMMA.mma reference profile prepareSpec

end TensorCore.RTXBlackwell.omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4
