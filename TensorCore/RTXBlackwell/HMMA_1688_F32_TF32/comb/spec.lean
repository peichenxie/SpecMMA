import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.RTXBlackwell.hmma_1688_f32_tf32
open TensorCore
open TensorCore.WideMMA

def shape : Shape := ⟨16, 8, 8⟩
def profile : WideMMA.Profile := ⟨shape, ⟨32, 8, 10, 13, false⟩, ⟨32, 8, 10, 13, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 8, 25, 891, false, 0, false⟩

abbrev prepareSpec := WideTFDPA.prepare profile
abbrev dotSpec := fdpaPort reference profile prepareSpec
abbrev fdpaSpec := dotSpec
abbrev dpaSpec := dotSpec
abbrev mmaSpec := WideMMA.mma reference profile prepareSpec

end TensorCore.RTXBlackwell.hmma_1688_f32_tf32
