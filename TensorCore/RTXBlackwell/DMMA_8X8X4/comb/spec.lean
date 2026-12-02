import TensorCore.Arithmetic.FMA

namespace TensorCore.RTXBlackwell.dmma_8x8x4
open TensorCore

def shape : Shape := ⟨8, 8, 4⟩

abbrev fmaSpec := FMA64.fma
abbrev dpaSpec := FMA64.dpaPort shape
abbrev mmaSpec := FMA64.mma shape

end TensorCore.RTXBlackwell.dmma_8x8x4
