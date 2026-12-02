import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.RTXBlackwell.qmma_16832_f16_e2m3_e2m3_ptx_f32
open TensorCore
open TensorCore.WideMMA

def shape : Shape := ⟨16, 8, 32⟩
def profile : WideMMA.Profile := ⟨shape, ⟨8, 2, 3, 0, false⟩, ⟨8, 2, 3, 0, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 32, 25, 891, false, 0, false⟩

abbrev prepareSpec := WideTFDPA.prepare profile
abbrev dotSpec := fdpaPort reference profile prepareSpec
abbrev fdpaSpec := dotSpec
abbrev dpaSpec := dotSpec
abbrev mmaSpec := WideMMA.mma reference profile prepareSpec

end TensorCore.RTXBlackwell.qmma_16832_f16_e2m3_e2m3_ptx_f32
