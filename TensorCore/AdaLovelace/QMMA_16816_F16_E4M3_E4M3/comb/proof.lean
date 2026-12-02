import TensorCore.AdaLovelace.QMMA_16816_F16_E4M3_E4M3.comb.spec
import TensorCore.AdaLovelace.QMMA_16816_F16_E4M3_E4M3.comb.leanrtl
import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.AdaLovelace.qmma_16816_f16_e4m3_e4m3
open TensorCore

theorem instruction_matches : LeanRTL.profile = profile := rfl

private theorem same_maximum : LeanRTL.Arithmetic.maximum = TFDPARTL.maximum := rfl

private theorem same_lowMask : LeanRTL.Arithmetic.lowMask = TFDPARTL.lowMask := rfl

private theorem same_decode : LeanRTL.Arithmetic.decode = TFDPARTL.decode := by
  unfold LeanRTL.Arithmetic.decode TFDPARTL.decode
  simp (config := {failIfUnchanged := false}) only [same_maximum, same_lowMask] <;> rfl

private theorem same_rescale : LeanRTL.Arithmetic.rescale = TFDPARTL.rescale := rfl

private theorem same_carryTerm : LeanRTL.Arithmetic.carryTerm = TFDPARTL.carryTerm := by
  unfold LeanRTL.Arithmetic.carryTerm TFDPARTL.carryTerm
  simp (config := {failIfUnchanged := false}) only [same_rescale] <;> rfl

private theorem same_productTerm : LeanRTL.Arithmetic.productTerm = TFDPARTL.productTerm := by
  unfold LeanRTL.Arithmetic.productTerm TFDPARTL.productTerm
  simp (config := {failIfUnchanged := false}) only [same_rescale] <;> rfl

private theorem same_specialFlags : LeanRTL.Arithmetic.specialFlags = TFDPARTL.specialFlags := rfl

private theorem same_aligned : LeanRTL.Arithmetic.aligned = TFDPARTL.aligned := rfl

private theorem same_topBit : LeanRTL.Arithmetic.topBit = TFDPARTL.topBit := rfl

private theorem same_quantize : LeanRTL.Arithmetic.quantize = TFDPARTL.quantize := by
  unfold LeanRTL.Arithmetic.quantize TFDPARTL.quantize
  simp (config := {failIfUnchanged := false}) only [same_lowMask] <;> rfl

private theorem same_encodeFinite : LeanRTL.Arithmetic.encodeFinite = TFDPARTL.encodeFinite := by
  unfold LeanRTL.Arithmetic.encodeFinite TFDPARTL.encodeFinite
  simp (config := {failIfUnchanged := false}) only [same_lowMask, same_maximum, same_topBit, same_quantize] <;> rfl

private theorem same_finish : LeanRTL.Arithmetic.finish = TFDPARTL.finish := by
  unfold LeanRTL.Arithmetic.finish TFDPARTL.finish
  simp (config := {failIfUnchanged := false}) only [same_lowMask, same_encodeFinite] <;> rfl

private theorem same_fdpa : LeanRTL.Arithmetic.fdpa = TFDPARTL.fdpa := by
  unfold LeanRTL.Arithmetic.fdpa TFDPARTL.fdpa
  simp (config := {failIfUnchanged := false}) only [same_carryTerm, same_decode, same_productTerm, same_maximum, same_specialFlags, same_aligned, same_finish] <;> rfl

theorem arithmetic_matches : LeanRTL.Arithmetic.fdpa = TFDPARTL.fdpa :=
  same_fdpa

theorem stage_connections : LeanRTL.stages = RTLGeometry.linearStages profile.groups profile.l := rfl

theorem matrix_connections : LeanRTL.cells = RTLGeometry.matrixCells shape := rfl

theorem fdpa_correct (a : Block 16 8) (b : Block 16 8) (c : BitVec 16) :
    LeanRTL.fdpaRTL a b c = fdpaSpec a b c := by
  unfold LeanRTL.fdpaRTL
  rw [arithmetic_matches]
  exact tfdpa_port_refines profile a b c

theorem dpa_correct (a : Block 16 8) (b : Block 16 8) (c : BitVec 16) :
    LeanRTL.dpaRTL a b c = dpaSpec a b c := by
  unfold LeanRTL.dpaRTL
  rw [arithmetic_matches, stage_connections]
  exact tfdpa_dpaVia_refines profile a b c

theorem mma_correct (a : A shape 8) (b : B shape 8) (c : Tile shape 16) :
    LeanRTL.mmaRTL a b c = mmaSpec a b c := by
  unfold LeanRTL.mmaRTL
  rw [arithmetic_matches, stage_connections, matrix_connections]
  exact tfdpa_mmaVia_refines profile a b c

theorem fdpa_trace (xs : List ((Block 16 8) × (Block 16 8) × BitVec 16)) (ys : List (BitVec 16)) :
    admits (fun (a, b, c) => LeanRTL.fdpaRTL a b c) xs ys ↔
      admits (fun (a, b, c) => fdpaSpec a b c) xs ys :=
  trace_refines (fun (a, b, c) => fdpa_correct a b c) xs ys

theorem dpa_trace (xs : List (Block 16 8 × Block 16 8 × BitVec 16))
    (ys : List (BitVec 16)) :
    admits (fun (a, b, c) => LeanRTL.dpaRTL a b c) xs ys ↔
      admits (fun (a, b, c) => dpaSpec a b c) xs ys :=
  trace_refines (fun (a, b, c) => dpa_correct a b c) xs ys

theorem mma_trace (xs : List (A shape 8 × B shape 8 × Tile shape 16))
    (ys : List (Tile shape 16)) :
    admits (fun (a, b, c) => LeanRTL.mmaRTL a b c) xs ys ↔
      admits (fun (a, b, c) => mmaSpec a b c) xs ys :=
  trace_refines (fun (a, b, c) => mma_correct a b c) xs ys

end TensorCore.AdaLovelace.qmma_16816_f16_e4m3_e4m3
