import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.Ampere.hmma_1688_f32
open TensorCore

def shape : Shape := ⟨16, 8, 8⟩
def profile : Profile := ⟨shape, f16, f16, f32, f32, 8, 1, 24, 23, 124, false⟩

abbrev fdpaSpec := TFDPA.fdpaPort profile
abbrev dpaSpec := TFDPA.dpaPort profile
abbrev mmaSpec := TFDPA.mma profile

end TensorCore.Ampere.hmma_1688_f32
