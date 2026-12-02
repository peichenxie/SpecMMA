import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.AdaLovelace.hmma_1684_f32_tf32
open TensorCore

def shape : Shape := ⟨16, 8, 4⟩
def profile : Profile := ⟨shape, tf32, tf32, f32, f32, 4, 1, 24, 23, 124, false⟩

abbrev fdpaSpec := TFDPA.fdpaPort profile
abbrev dpaSpec := TFDPA.dpaPort profile
abbrev mmaSpec := TFDPA.mma profile

end TensorCore.AdaLovelace.hmma_1684_f32_tf32
