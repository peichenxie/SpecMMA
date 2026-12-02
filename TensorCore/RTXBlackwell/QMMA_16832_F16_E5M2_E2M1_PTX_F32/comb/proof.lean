import TensorCore.RTXBlackwell.QMMA_16832_F16_E5M2_E2M1_PTX_F32.comb.leanrtl

namespace TensorCore.RTXBlackwell.qmma_16832_f16_e5m2_e2m1_ptx_f32
open TensorCore
open TensorCore.WideMMA

theorem instruction_matches : LeanRTL.rtlProfile = profile := rfl

theorem arithmetic_matches : RTL.arithmetic = reference := RTL.arithmetic_matches

theorem preparation_matches : LeanRTL.prepareRTL = prepareSpec :=
  WideTFDPA.preparation_matches profile

theorem fdpa_correct (a : Block 32 8) (b : Block 32 8) (c : BitVec 32)
    (alpha beta : Block profile.scaleCount 8) :
    LeanRTL.fdpaRTL a b c alpha beta = fdpaSpec a b c alpha beta := by
  unfold LeanRTL.fdpaRTL
  rw [arithmetic_matches, preparation_matches]
  rfl

theorem dpa_correct (a : Block 32 8) (b : Block 32 8) (c : BitVec 32)
    (alpha beta : Block profile.scaleCount 8) :
    LeanRTL.dpaRTL a b c alpha beta = dpaSpec a b c alpha beta :=
  fdpa_correct a b c alpha beta

theorem mma_correct (a : A shape 8) (b : B shape 8) (c : Tile shape 32)
    (alpha : ScalesA profile) (beta : ScalesB profile) :
    LeanRTL.mmaRTL a b c alpha beta = mmaSpec a b c alpha beta := by
  unfold LeanRTL.mmaRTL
  rw [arithmetic_matches, preparation_matches]
  rfl

theorem fdpa_trace (xs : List (Block 32 8 × Block 32 8 × BitVec 32 ×
    Block profile.scaleCount 8 × Block profile.scaleCount 8)) (ys : List (BitVec 32)) :
    admits (fun (a, b, c, alpha, beta) => LeanRTL.fdpaRTL a b c alpha beta) xs ys ↔
      admits (fun (a, b, c, alpha, beta) => fdpaSpec a b c alpha beta) xs ys :=
  trace_refines (fun (a, b, c, alpha, beta) => fdpa_correct a b c alpha beta) xs ys

theorem dpa_trace (xs : List (Block 32 8 × Block 32 8 × BitVec 32 ×
    Block profile.scaleCount 8 × Block profile.scaleCount 8)) (ys : List (BitVec 32)) :
    admits (fun (a, b, c, alpha, beta) => LeanRTL.dpaRTL a b c alpha beta) xs ys ↔
      admits (fun (a, b, c, alpha, beta) => dpaSpec a b c alpha beta) xs ys :=
  fdpa_trace xs ys

theorem mma_trace (xs : List (A shape 8 × B shape 8 × Tile shape 32 ×
    ScalesA profile × ScalesB profile)) (ys : List (Tile shape 32)) :
    admits (fun (a, b, c, alpha, beta) => LeanRTL.mmaRTL a b c alpha beta) xs ys ↔
      admits (fun (a, b, c, alpha, beta) => mmaSpec a b c alpha beta) xs ys :=
  trace_refines (fun (a, b, c, alpha, beta) => mma_correct a b c alpha beta) xs ys

end TensorCore.RTXBlackwell.qmma_16832_f16_e5m2_e2m1_ptx_f32
