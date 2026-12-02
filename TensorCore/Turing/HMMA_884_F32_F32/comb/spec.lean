import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.Turing.hmma_884_f32_f32
open TensorCore

def shape : Shape := ⟨8, 8, 4⟩
def profile : Profile := ⟨shape, f16, f16, f32, f32, 4, 1, 23, 23, 125, false⟩

abbrev fdpaSpec := TFDPA.fdpaPort profile
abbrev dpaSpec := TFDPA.dpaPort profile
abbrev mmaSpec := TFDPA.mma profile

end TensorCore.Turing.hmma_884_f32_f32
