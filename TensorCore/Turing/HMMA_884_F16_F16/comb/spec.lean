import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.Turing.hmma_884_f16_f16
open TensorCore

def shape : Shape := ⟨8, 8, 4⟩
def profile : Profile := ⟨shape, f16, f16, f16, f16, 4, 1, 23, 10, 237, true⟩

abbrev fdpaSpec := TFDPA.fdpaPort profile
abbrev dpaSpec := TFDPA.dpaPort profile
abbrev mmaSpec := TFDPA.mma profile

end TensorCore.Turing.hmma_884_f16_f16
