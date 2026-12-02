import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.AdaLovelace.hmma_16816_f32_bf16
open TensorCore

def shape : Shape := ⟨16, 8, 16⟩
def profile : Profile := ⟨shape, bf16, bf16, f32, f32, 8, 2, 24, 23, 124, false⟩

abbrev fdpaSpec := TFDPA.fdpaPort profile
abbrev dpaSpec := TFDPA.dpaPort profile
abbrev mmaSpec := TFDPA.mma profile

end TensorCore.AdaLovelace.hmma_16816_f32_bf16
