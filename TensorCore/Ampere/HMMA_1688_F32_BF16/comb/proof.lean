import TensorCore.Ampere.HMMA_1688_F32_BF16.comb.leanrtl
import TensorCore.Ampere.HMMA_1688_F32_BF16.seq.proof

namespace TensorCore.Ampere.hmma_1688_f32_bf16
open TensorCore

set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

private theorem carry_eq : CombRTL.Raw.carry = CycleRTL.Raw.carry := rfl
private theorem product0_eq : CombRTL.Raw.product0 = CycleRTL.Raw.product0 := rfl
private theorem product1_eq : CombRTL.Raw.product1 = CycleRTL.Raw.product1 := rfl
private theorem product2_eq : CombRTL.Raw.product2 = CycleRTL.Raw.product2 := rfl
private theorem product3_eq : CombRTL.Raw.product3 = CycleRTL.Raw.product3 := rfl
private theorem product4_eq : CombRTL.Raw.product4 = CycleRTL.Raw.product4 := rfl
private theorem product5_eq : CombRTL.Raw.product5 = CycleRTL.Raw.product5 := rfl
private theorem product6_eq : CombRTL.Raw.product6 = CycleRTL.Raw.product6 := rfl
private theorem product7_eq : CombRTL.Raw.product7 = CycleRTL.Raw.product7 := rfl
private theorem summary_eq : CombRTL.Raw.summary = CycleRTL.Raw.summary := rfl
private theorem sum_eq : CombRTL.Raw.sum = CycleRTL.Raw.sum := rfl
private theorem encode_eq : CombRTL.Raw.encode = CycleRTL.Raw.encode := rfl

theorem arithmetic_matches (a b : BitVec 128) (c : BitVec 32) :
    CombRTL.fdpaRTL a b c = CycleRTL.encode (CycleRTL.accumulate (CycleRTL.prepare a b c)) := by
  simp only [CombRTL.fdpaRTL, carry_eq, product0_eq, product1_eq, product2_eq, product3_eq,
    product4_eq, product5_eq, product6_eq, product7_eq, summary_eq, sum_eq, encode_eq]
  rfl

theorem matrix_connections : CombRTL.cells = CycleRTL.cells := rfl

theorem fdpa_correct (a b : Block 8 16) (c : BitVec 32) :
    CombRTL.fdpaRTL a b c = fdpaSpec a b c := by
  rw [arithmetic_matches]
  exact CycleProof.stage_fdpa_correct a b c

theorem dpa_correct (a b : Block 8 16) (c : BitVec 32) :
    CombRTL.dpaRTL a b c = dpaSpec a b c := by
  rw [CombRTL.dpaRTL, fdpa_correct]
  simp only [fdpaSpec, dpaSpec, TFDPA.fdpaPort, TFDPA.dpaPort, TFDPA.dpa,
    profile, List.range_one, List.foldl_cons, List.foldl_nil, Nat.zero_mul, Nat.zero_add]
  rfl

theorem mma_correct (a : A shape 16) (b : B shape 16) (c : Tile shape 32) :
    CombRTL.mmaRTL a b c = mmaSpec a b c := by
  rw [← CycleProof.staged_mma_correct]
  unfold CombRTL.mmaRTL CycleRTL.encodeTile
  apply RTLGeometry.pack_congr
  intro i _
  simp only [CombRTL.dpaRTL, matrix_connections, CycleRTL.prepareTile, CycleRTL.accumulateTile]
  exact arithmetic_matches _ _ _

theorem fdpa_trace (xs : List (Block 8 16 × Block 8 16 × BitVec 32)) (ys : List (BitVec 32)) :
    admits (fun (a, b, c) => CombRTL.fdpaRTL a b c) xs ys ↔
      admits (fun (a, b, c) => fdpaSpec a b c) xs ys :=
  trace_refines (fun (a, b, c) => fdpa_correct a b c) xs ys

theorem dpa_trace (xs : List (Block 8 16 × Block 8 16 × BitVec 32)) (ys : List (BitVec 32)) :
    admits (fun (a, b, c) => CombRTL.dpaRTL a b c) xs ys ↔
      admits (fun (a, b, c) => dpaSpec a b c) xs ys :=
  trace_refines (fun (a, b, c) => dpa_correct a b c) xs ys

theorem mma_trace (xs : List (A shape 16 × B shape 16 × Tile shape 32)) (ys : List (Tile shape 32)) :
    admits (fun (a, b, c) => CombRTL.mmaRTL a b c) xs ys ↔
      admits (fun (a, b, c) => mmaSpec a b c) xs ys :=
  trace_refines (fun (a, b, c) => mma_correct a b c) xs ys

end TensorCore.Ampere.hmma_1688_f32_bf16
