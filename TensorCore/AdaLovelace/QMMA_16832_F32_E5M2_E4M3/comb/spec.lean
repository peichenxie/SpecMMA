import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.AdaLovelace.qmma_16832_f32_e5m2_e4m3
open TensorCore

def shape : Shape := ⟨16, 8, 32⟩
def profile : Profile := ⟨shape, e5m2, e4m3, f32, f32, 16, 2, 13, 13, 124, false⟩

abbrev fdpaSpec := TFDPA.fdpaPort profile
abbrev dpaSpec := TFDPA.dpaPort profile
abbrev mmaSpec := TFDPA.mma profile

end TensorCore.AdaLovelace.qmma_16832_f32_e5m2_e4m3
