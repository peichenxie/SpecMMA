import TensorCore.Arithmetic.FDPACommon

namespace TensorCore.GSTFDPA
open WideMMA

/-- One E2M1 product in integer units of 1/4. -/
def fp4Product (a b : Term64) : Bits64 :=
  signedMag ((a.mag * b.mag) <<< (a.expo + b.expo - 2048)) (a.neg != b.neg)

/-- Apply the scale of a group after its exact local sum. Keep the scale exponent
    if opposite signed products cancel in a group with nonzero products. -/
def groupTerm (sum : Bits64) (nonzero : Bool) (a b : Term64) (scaleFrac F zeroExp : Word) : Term64 :=
  let neg := (9223372036854775808 : Bits64).ule sum
  let mag := signedMag sum neg * a.mag * b.mag
  let e := if !nonzero || a.mag == 0 || b.mag == 0 then zeroExp else a.expo + b.expo - 1024
  ⟨rescale mag (2 + scaleFrac) F, e, neg, a.isNan || b.isNan, false⟩

end TensorCore.GSTFDPA

namespace TensorCore.GSTFDPA.RTL
open BitVec (ult ule)
open WideMMA

def fp4Product (a : Term64) (b : Term64) : Bits64 :=
  (WideMMA.RTL.signedMag ((a.mag * b.mag) <<< ((a.expo + b.expo) - (2048 : Word))) (a.neg != b.neg))

def groupTerm (sum : Bits64) (nonzero : Bool) (a : Term64) (b : Term64) (scaleFrac : Word) (F : Word) (zeroExp : Word) : Term64 :=
  let neg := (ule (9223372036854775808 : Bits64) sum)
  let mag := (((WideMMA.RTL.signedMag sum neg) * a.mag) * b.mag)
  let expo := (if (((!nonzero) || (a.mag == (0 : Bits64))) || (b.mag == (0 : Bits64))) then zeroExp else ((a.expo + b.expo) - (1024 : Word)))
  ⟨(WideMMA.RTL.rescale mag ((2 : Word) + scaleFrac) F), expo, neg, (a.isNan || b.isNan), false⟩

theorem fp4Product_matches : fp4Product = GSTFDPA.fp4Product := rfl
theorem groupTerm_matches : groupTerm = GSTFDPA.groupTerm := rfl

end TensorCore.GSTFDPA.RTL

namespace TensorCore.GSTFDPA
open WideMMA

/-- Sum products exactly within each group of 16, then apply its block scales. -/
def prepareWith (u : Arithmetic) (fp4 : Term64 → Term64 → Bits64)
    (group : Bits64 → Bool → Term64 → Term64 → Word → Word → Word → Term64)
    (decodeScale : Word → Bool → Term64)
    (p : WideMMA.Profile) (a b : Nat → Word) (c : Word) (alpha beta : Nat → Word) : Prepared :=
  let terms := (List.range (p.lanes / 16)).map fun i =>
    let g := (List.range 16).foldl (fun (sum, nonzero) j =>
      let l := i*16+j
      let z := fp4 (decodeOperand u p.a (a l)) (decodeOperand u p.b (b l))
      (sum + z, nonzero || z != 0)) ((0 : Bits64), false)
    let s := i * 16 / p.scaleBlock
    group g.1 g.2 (decodeScale (alpha s) p.ue4m3) (decodeScale (beta s) p.ue4m3)
      (if p.ue4m3 then 6 else 0) p.fraction p.zeroExp
  withAccumulator u p c terms

abbrev prepare := prepareWith reference fp4Product groupTerm scaleDecode
abbrev prepareRTL := prepareWith WideMMA.RTL.arithmetic RTL.fp4Product RTL.groupTerm WideMMA.RTL.scaleDecode

theorem preparation_matches (p : WideMMA.Profile) : prepareRTL p = prepare p := by
  unfold prepareRTL prepare
  rw [WideMMA.RTL.arithmetic_matches, RTL.fp4Product_matches, RTL.groupTerm_matches,
      WideMMA.RTL.scaleDecode_matches]

end TensorCore.GSTFDPA
