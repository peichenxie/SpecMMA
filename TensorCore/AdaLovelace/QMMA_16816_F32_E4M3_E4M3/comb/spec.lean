import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.AdaLovelace.qmma_16816_f32_e4m3_e4m3
open TensorCore

def shape : Shape := ⟨16, 8, 16⟩
def profile : Profile := ⟨shape, e4m3, e4m3, f32, f32, 16, 1, 13, 13, 124, false⟩

abbrev fdpaSpec := TFDPA.fdpaPort profile
abbrev dpaSpec := TFDPA.dpaPort profile
abbrev mmaSpec := TFDPA.mma profile

end TensorCore.AdaLovelace.qmma_16816_f32_e4m3_e4m3
