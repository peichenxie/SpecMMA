import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.RTXBlackwell.hmma_16816_f32
open TensorCore
open TensorCore.WideMMA

def shape : Shape := ⟨16, 8, 16⟩
def profile : WideMMA.Profile := ⟨shape, ⟨16, 5, 10, 0, false⟩, ⟨16, 5, 10, 0, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 16, 25, 891, false, 0, false⟩

abbrev prepareSpec := WideTFDPA.prepare profile
abbrev dotSpec := fdpaPort reference profile prepareSpec
abbrev fdpaSpec := dotSpec
abbrev dpaSpec := dotSpec
abbrev mmaSpec := WideMMA.mma reference profile prepareSpec

end TensorCore.RTXBlackwell.hmma_16816_f32
