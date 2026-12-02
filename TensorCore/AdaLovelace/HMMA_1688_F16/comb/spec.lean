import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.AdaLovelace.hmma_1688_f16
open TensorCore

def shape : Shape := ⟨16, 8, 8⟩
def profile : Profile := ⟨shape, f16, f16, f16, f16, 8, 1, 24, 10, 236, true⟩

abbrev fdpaSpec := TFDPA.fdpaPort profile
abbrev dpaSpec := TFDPA.dpaPort profile
abbrev mmaSpec := TFDPA.mma profile

end TensorCore.AdaLovelace.hmma_1688_f16
