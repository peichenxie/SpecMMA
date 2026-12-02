import TensorCore.Arithmetic.ST_FDPA

namespace TensorCore.RTXBlackwell.qmma_sf_16832_f32_e5m2_e3m2_e8
open TensorCore
open TensorCore.WideMMA

def shape : Shape := ⟨16, 8, 32⟩
def profile : WideMMA.Profile := ⟨shape, ⟨8, 5, 2, 0, false⟩, ⟨8, 3, 2, 0, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 32, 25, 891, false, 32, false⟩

abbrev prepareSpec := STFDPA.prepare profile
abbrev dotSpec := fdpaPort reference profile prepareSpec
abbrev fdpaSpec := dotSpec
abbrev dpaSpec := dotSpec
abbrev mmaSpec := WideMMA.mma reference profile prepareSpec

end TensorCore.RTXBlackwell.qmma_sf_16832_f32_e5m2_e3m2_e8
