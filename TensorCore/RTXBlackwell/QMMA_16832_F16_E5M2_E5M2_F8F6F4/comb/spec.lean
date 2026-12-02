import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.RTXBlackwell.qmma_16832_f16_e5m2_e5m2_f8f6f4
open TensorCore
open TensorCore.WideMMA

def shape : Shape := ⟨16, 8, 32⟩
def profile : WideMMA.Profile := ⟨shape, ⟨8, 5, 2, 0, false⟩, ⟨8, 5, 2, 0, false⟩, ⟨16, 5, 10, 0, false⟩, ⟨16, 5, 10, 0, false⟩, 32, 25, 1003, true, 0, false⟩

abbrev prepareSpec := WideTFDPA.prepare profile
abbrev dotSpec := fdpaPort reference profile prepareSpec
abbrev fdpaSpec := dotSpec
abbrev dpaSpec := dotSpec
abbrev mmaSpec := WideMMA.mma reference profile prepareSpec

end TensorCore.RTXBlackwell.qmma_16832_f16_e5m2_e5m2_f8f6f4
