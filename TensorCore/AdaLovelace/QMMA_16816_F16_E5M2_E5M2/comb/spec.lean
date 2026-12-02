import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.AdaLovelace.qmma_16816_f16_e5m2_e5m2
open TensorCore

def shape : Shape := ⟨16, 8, 16⟩
def profile : Profile := ⟨shape, e5m2, e5m2, f16, f16, 16, 1, 13, 10, 236, true⟩

abbrev fdpaSpec := TFDPA.fdpaPort profile
abbrev dpaSpec := TFDPA.dpaPort profile
abbrev mmaSpec := TFDPA.mma profile

end TensorCore.AdaLovelace.qmma_16816_f16_e5m2_e5m2
