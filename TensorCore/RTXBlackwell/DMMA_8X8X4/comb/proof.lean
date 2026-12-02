import TensorCore.RTXBlackwell.DMMA_8X8X4.comb.spec
import TensorCore.RTXBlackwell.DMMA_8X8X4.comb.leanrtl
import TensorCore.Arithmetic.FMA

namespace TensorCore.RTXBlackwell.dmma_8x8x4
open TensorCore

theorem instruction_matches : LeanRTL.shape = shape := rfl

private theorem same_exponent : LeanRTL.Arithmetic.exponent = FMA64RTL.exponent := rfl

private theorem same_fraction : LeanRTL.Arithmetic.fraction = FMA64RTL.fraction := rfl

private theorem same_negative : LeanRTL.Arithmetic.negative = FMA64RTL.negative := rfl

private theorem same_isNan : LeanRTL.Arithmetic.isNan = FMA64RTL.isNan := by
  unfold LeanRTL.Arithmetic.isNan FMA64RTL.isNan
  simp (config := {failIfUnchanged := false}) only [same_exponent, same_fraction] <;> rfl

private theorem same_isInf : LeanRTL.Arithmetic.isInf = FMA64RTL.isInf := by
  unfold LeanRTL.Arithmetic.isInf FMA64RTL.isInf
  simp (config := {failIfUnchanged := false}) only [same_exponent, same_fraction] <;> rfl

private theorem same_mantissa : LeanRTL.Arithmetic.mantissa = FMA64RTL.mantissa := by
  unfold LeanRTL.Arithmetic.mantissa FMA64RTL.mantissa
  simp (config := {failIfUnchanged := false}) only [same_exponent, same_fraction] <;> rfl

private theorem same_fieldShift : LeanRTL.Arithmetic.fieldShift = FMA64RTL.fieldShift := by
  unfold LeanRTL.Arithmetic.fieldShift FMA64RTL.fieldShift
  simp (config := {failIfUnchanged := false}) only [same_exponent] <;> rfl

private theorem same_signedInfinity : LeanRTL.Arithmetic.signedInfinity = FMA64RTL.signedInfinity := rfl

private theorem same_leadingIndex : LeanRTL.Arithmetic.leadingIndex = FMA64RTL.leadingIndex := rfl

private theorem same_packMagnitude : LeanRTL.Arithmetic.packMagnitude = FMA64RTL.packMagnitude := by
  unfold LeanRTL.Arithmetic.packMagnitude FMA64RTL.packMagnitude
  simp (config := {failIfUnchanged := false}) only [same_leadingIndex, same_signedInfinity, same_fraction] <;> rfl

private theorem same_fma64 : LeanRTL.Arithmetic.fma64 = FMA64RTL.fma64 := by
  unfold LeanRTL.Arithmetic.fma64 FMA64RTL.fma64
  simp (config := {failIfUnchanged := false}) only [same_negative, same_isInf, same_isNan, same_mantissa, same_fieldShift, same_signedInfinity, same_packMagnitude] <;> rfl

theorem arithmetic_matches : LeanRTL.Arithmetic.fma64 = FMA64RTL.fma64 :=
  same_fma64

theorem stage_connections : LeanRTL.stages = RTLGeometry.linearStages shape.k 1 := rfl

theorem matrix_connections : LeanRTL.cells = RTLGeometry.matrixCells shape := rfl

theorem fma_correct (a : Bits64) (b : Bits64) (c : BitVec 64) :
    LeanRTL.fmaRTL a b c = fmaSpec a b c := by
  unfold LeanRTL.fmaRTL
  rw [arithmetic_matches]
  exact fma64_refines a b c

theorem dpa_correct (a : Block 4 64) (b : Block 4 64) (c : BitVec 64) :
    LeanRTL.dpaRTL a b c = dpaSpec a b c := by
  unfold LeanRTL.dpaRTL
  rw [arithmetic_matches, stage_connections]
  exact fma_dpaVia_refines shape a b c

theorem mma_correct (a : A shape 64) (b : B shape 64) (c : Tile shape 64) :
    LeanRTL.mmaRTL a b c = mmaSpec a b c := by
  unfold LeanRTL.mmaRTL
  rw [arithmetic_matches, stage_connections, matrix_connections]
  exact fma_mmaVia_refines shape a b c

theorem fma_trace (xs : List ((Bits64) × (Bits64) × BitVec 64)) (ys : List (BitVec 64)) :
    admits (fun (a, b, c) => LeanRTL.fmaRTL a b c) xs ys ↔
      admits (fun (a, b, c) => fmaSpec a b c) xs ys :=
  trace_refines (fun (a, b, c) => fma_correct a b c) xs ys

theorem dpa_trace (xs : List (Block 4 64 × Block 4 64 × BitVec 64))
    (ys : List (BitVec 64)) :
    admits (fun (a, b, c) => LeanRTL.dpaRTL a b c) xs ys ↔
      admits (fun (a, b, c) => dpaSpec a b c) xs ys :=
  trace_refines (fun (a, b, c) => dpa_correct a b c) xs ys

theorem mma_trace (xs : List (A shape 64 × B shape 64 × Tile shape 64))
    (ys : List (Tile shape 64)) :
    admits (fun (a, b, c) => LeanRTL.mmaRTL a b c) xs ys ↔
      admits (fun (a, b, c) => mmaSpec a b c) xs ys :=
  trace_refines (fun (a, b, c) => mma_correct a b c) xs ys

end TensorCore.RTXBlackwell.dmma_8x8x4
