import TensorCore.RTXBlackwell.OMMA_SF_16864_F32_E2M1_E2M1_UE4M3_4X_B16_MXF4NVF4.comb.leanrtl

namespace TensorCore.RTXBlackwell.omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4
open TensorCore
open TensorCore.WideMMA

theorem instruction_matches : LeanRTL.rtlProfile = profile := rfl

theorem arithmetic_matches : RTL.arithmetic = reference := RTL.arithmetic_matches

theorem preparation_matches : LeanRTL.prepareRTL = prepareSpec :=
  GSTFDPA.preparation_matches profile

theorem fdpa_correct (a : Block 64 4) (b : Block 64 4) (c : BitVec 32)
    (alpha beta : Block profile.scaleCount 8) :
    LeanRTL.fdpaRTL a b c alpha beta = fdpaSpec a b c alpha beta := by
  unfold LeanRTL.fdpaRTL
  rw [arithmetic_matches, preparation_matches]
  rfl

theorem dpa_correct (a : Block 64 4) (b : Block 64 4) (c : BitVec 32)
    (alpha beta : Block profile.scaleCount 8) :
    LeanRTL.dpaRTL a b c alpha beta = dpaSpec a b c alpha beta :=
  fdpa_correct a b c alpha beta

theorem mma_correct (a : A shape 4) (b : B shape 4) (c : Tile shape 32)
    (alpha : ScalesA profile) (beta : ScalesB profile) :
    LeanRTL.mmaRTL a b c alpha beta = mmaSpec a b c alpha beta := by
  unfold LeanRTL.mmaRTL
  rw [arithmetic_matches, preparation_matches]
  rfl

theorem fdpa_trace (xs : List (Block 64 4 × Block 64 4 × BitVec 32 ×
    Block profile.scaleCount 8 × Block profile.scaleCount 8)) (ys : List (BitVec 32)) :
    admits (fun (a, b, c, alpha, beta) => LeanRTL.fdpaRTL a b c alpha beta) xs ys ↔
      admits (fun (a, b, c, alpha, beta) => fdpaSpec a b c alpha beta) xs ys :=
  trace_refines (fun (a, b, c, alpha, beta) => fdpa_correct a b c alpha beta) xs ys

theorem dpa_trace (xs : List (Block 64 4 × Block 64 4 × BitVec 32 ×
    Block profile.scaleCount 8 × Block profile.scaleCount 8)) (ys : List (BitVec 32)) :
    admits (fun (a, b, c, alpha, beta) => LeanRTL.dpaRTL a b c alpha beta) xs ys ↔
      admits (fun (a, b, c, alpha, beta) => dpaSpec a b c alpha beta) xs ys :=
  fdpa_trace xs ys

theorem mma_trace (xs : List (A shape 4 × B shape 4 × Tile shape 32 ×
    ScalesA profile × ScalesB profile)) (ys : List (Tile shape 32)) :
    admits (fun (a, b, c, alpha, beta) => LeanRTL.mmaRTL a b c alpha beta) xs ys ↔
      admits (fun (a, b, c, alpha, beta) => mmaSpec a b c alpha beta) xs ys :=
  trace_refines (fun (a, b, c, alpha, beta) => mma_correct a b c alpha beta) xs ys

end TensorCore.RTXBlackwell.omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4
