import TensorCore.Basic.Common

namespace TensorCore

abbrev Wide := BitVec 4198

end TensorCore

namespace TensorCore.FMA64

def exp (x : Bits64) : Bits64 := (x >>> (52 : Bits64)) &&& 2047
def frac (x : Bits64) : Bits64 := x &&& 4503599627370495
def neg (x : Bits64) : Bool := (9223372036854775808 : Bits64).ule x
def nan (x : Bits64) : Bool := exp x == 2047 && frac x != 0
def inf (x : Bits64) : Bool := exp x == 2047 && frac x == 0
def mant (x : Bits64) : Bits64 := frac x ||| (if exp x == 0 then 0 else 4503599627370496)

def shift (x : Bits64) : Word :=
  let e := narrow 32 (exp x)
  if e == 0 then 0 else e - 1

def infinity (negative : Bool) : Bits64 :=
  if negative then 18442240474082181120 else 9218868437227405312

/-- Count the leading magnitude bit using successive powers of two.
    Index zero also covers magnitude zero. -/
def leading (x : Wide) : Word :=
  ([4096, 2048, 1024, 512, 256, 128, 64, 32, 16, 8, 4, 2, 1] : List Word).foldl
    (fun s step =>
      let hi := s.2 >>> step
      (if hi == 0 then s.1 else s.1 + step, if hi == 0 then s.2 else hi)) (0, x) |>.1

/-- Encode mag * 2^-2148 with one nearest-even rounding, including underflow. -/
def encode (mag : Wide) (negative : Bool) : Bits64 :=
  let top := leading mag
  let scale := if top.ult 1126 then (1126 : Word) else top
  let sh := scale - 52
  let pos := sh - 1
  let q := narrow 64 (mag >>> sh)
  let guardBit := ((mag >>> pos) &&& 1) != 0
  let sticky := (mag &&& (((1 : Wide) <<< pos) - 1)) != 0
  let rounded := q + (if guardBit && (sticky || (q &&& 1) != 0) then 1 else 0)
  let carry := (9007199254740992 : Bits64).ule rounded
  let sig := if carry then rounded >>> (1 : Bits64) else rounded
  let e := narrow 64 (scale - 1125) + (if carry then 1 else 0)
  let sign := if negative then (9223372036854775808 : Bits64) else 0
  if (2047 : Bits64).ule e then infinity negative
  else sign ||| (if sig.ult 4503599627370496 then 0 else e <<< (52 : Bits64)) ||| frac sig

/-- One IEEE binary64 fused multiply-add with a deterministic quiet NaN encoding. -/
def fma (a b c : Bits64) : Bits64 :=
  let pn := neg a != neg b
  let cn := neg c
  let pi := inf a || inf b
  let ci := inf c
  let invalid := nan a || nan b || nan c || (pi && (mant a == 0 || mant b == 0)) ||
    (pi && ci && pn != cn)
  let p := (narrow 4198 (mant a) * narrow 4198 (mant b)) <<< (shift a + shift b)
  let z := narrow 4198 (mant c) <<< (shift c + 1074)
  let mag := if pn == cn then p + z else if p.ult z then z - p else p - z
  let negative := if pn == cn then pn else if p == z then false else if p.ult z then cn else pn
  if invalid then 9221120237041090560 else if pi then infinity pn else if ci then infinity cn
  else encode mag negative

def dot (k : Nat) (a b : Nat → Bits64) (c : Bits64) : Bits64 :=
  (List.range k).foldl (fun carry j => fma (a j) (b j) carry) c

def dpaPort (s : Shape) (a b : Block s.k 64) (c : Bits64) : Bits64 :=
  dot s.k (fun i => getLane 64 i a) (fun i => getLane 64 i b) c

def mma (s : Shape) (a : A s 64) (b : B s 64) (c : Tile s 64) : Tile s 64 :=
  pack 64 (s.m * s.n) (fun i =>
    dot s.k (fun j => getLane 64 ((i / s.n) * s.k + j) a)
      (fun j => getLane 64 (j * s.n + i % s.n) b) (getLane 64 i c))

end TensorCore.FMA64

namespace TensorCore.FMA64RTL
open BitVec (ult ule)

def exponent (x : Bits64) : Bits64 :=
  ((x >>> (52 : Bits64)) &&& (2047 : Bits64))

def fraction (x : Bits64) : Bits64 :=
  (x &&& (4503599627370495 : Bits64))

def negative (x : Bits64) : Bool :=
  (ule (9223372036854775808 : Bits64) x)

def isNan (x : Bits64) : Bool :=
  (((exponent x) == (2047 : Bits64)) && ((fraction x) != (0 : Bits64)))

def isInf (x : Bits64) : Bool :=
  (((exponent x) == (2047 : Bits64)) && ((fraction x) == (0 : Bits64)))

def mantissa (x : Bits64) : Bits64 :=
  ((fraction x) ||| (if ((exponent x) == (0 : Bits64)) then (0 : Bits64) else (4503599627370496 : Bits64)))

def fieldShift (x : Bits64) : Word :=
  let e := (narrow 32 (exponent x))
  (if (e == (0 : Word)) then (0 : Word) else (e - (1 : Word)))

def signedInfinity (neg : Bool) : Bits64 :=
  (if neg then (18442240474082181120 : Bits64) else (9218868437227405312 : Bits64))

def leadingIndex (x : Wide) : Word :=
  let shifted0 := (x >>> (4096 : Word))
  let value0 := (if (shifted0 == (0 : Wide)) then x else shifted0)
  let index0 := (if (shifted0 == (0 : Wide)) then (0 : Word) else ((0 : Word) + (4096 : Word)))
  let shifted1 := (value0 >>> (2048 : Word))
  let value1 := (if (shifted1 == (0 : Wide)) then value0 else shifted1)
  let index1 := (if (shifted1 == (0 : Wide)) then index0 else (index0 + (2048 : Word)))
  let shifted2 := (value1 >>> (1024 : Word))
  let value2 := (if (shifted2 == (0 : Wide)) then value1 else shifted2)
  let index2 := (if (shifted2 == (0 : Wide)) then index1 else (index1 + (1024 : Word)))
  let shifted3 := (value2 >>> (512 : Word))
  let value3 := (if (shifted3 == (0 : Wide)) then value2 else shifted3)
  let index3 := (if (shifted3 == (0 : Wide)) then index2 else (index2 + (512 : Word)))
  let shifted4 := (value3 >>> (256 : Word))
  let value4 := (if (shifted4 == (0 : Wide)) then value3 else shifted4)
  let index4 := (if (shifted4 == (0 : Wide)) then index3 else (index3 + (256 : Word)))
  let shifted5 := (value4 >>> (128 : Word))
  let value5 := (if (shifted5 == (0 : Wide)) then value4 else shifted5)
  let index5 := (if (shifted5 == (0 : Wide)) then index4 else (index4 + (128 : Word)))
  let shifted6 := (value5 >>> (64 : Word))
  let value6 := (if (shifted6 == (0 : Wide)) then value5 else shifted6)
  let index6 := (if (shifted6 == (0 : Wide)) then index5 else (index5 + (64 : Word)))
  let shifted7 := (value6 >>> (32 : Word))
  let value7 := (if (shifted7 == (0 : Wide)) then value6 else shifted7)
  let index7 := (if (shifted7 == (0 : Wide)) then index6 else (index6 + (32 : Word)))
  let shifted8 := (value7 >>> (16 : Word))
  let value8 := (if (shifted8 == (0 : Wide)) then value7 else shifted8)
  let index8 := (if (shifted8 == (0 : Wide)) then index7 else (index7 + (16 : Word)))
  let shifted9 := (value8 >>> (8 : Word))
  let value9 := (if (shifted9 == (0 : Wide)) then value8 else shifted9)
  let index9 := (if (shifted9 == (0 : Wide)) then index8 else (index8 + (8 : Word)))
  let shifted10 := (value9 >>> (4 : Word))
  let value10 := (if (shifted10 == (0 : Wide)) then value9 else shifted10)
  let index10 := (if (shifted10 == (0 : Wide)) then index9 else (index9 + (4 : Word)))
  let shifted11 := (value10 >>> (2 : Word))
  let value11 := (if (shifted11 == (0 : Wide)) then value10 else shifted11)
  let index11 := (if (shifted11 == (0 : Wide)) then index10 else (index10 + (2 : Word)))
  let shifted12 := (value11 >>> (1 : Word))
  let index12 := (if (shifted12 == (0 : Wide)) then index11 else (index11 + (1 : Word)))
  index12

def packMagnitude (mag : Wide) (neg : Bool) : Bits64 :=
  let high := (leadingIndex mag)
  let scale := (if (ult high (1126 : Word)) then (1126 : Word) else high)
  let shift := (scale - (52 : Word))
  let guardPos := (shift - (1 : Word))
  let q := (narrow 64 (mag >>> shift))
  let guardBit := (((mag >>> guardPos) &&& (1 : Wide)) != (0 : Wide))
  let sticky := ((mag &&& (((1 : Wide) <<< guardPos) - (1 : Wide))) != (0 : Wide))
  let rounded := (q + (if (guardBit && (sticky || ((q &&& (1 : Bits64)) != (0 : Bits64)))) then (1 : Bits64) else (0 : Bits64)))
  let carry := (ule (9007199254740992 : Bits64) rounded)
  let sig := (if carry then (rounded >>> (1 : Bits64)) else rounded)
  let expCode := ((narrow 64 (scale - (1125 : Word))) + (if carry then (1 : Bits64) else (0 : Bits64)))
  let signBits := (if neg then (9223372036854775808 : Bits64) else (0 : Bits64))
  (if (ule (2047 : Bits64) expCode) then (signedInfinity neg) else ((signBits ||| (if (ult sig (4503599627370496 : Bits64)) then (0 : Bits64) else (expCode <<< (52 : Bits64)))) ||| (fraction sig)))

def fma64 (a : Bits64) (b : Bits64) (c : Bits64) : Bits64 :=
  let pn := ((negative a) != (negative b))
  let cn := (negative c)
  let pi := ((isInf a) || (isInf b))
  let ci := (isInf c)
  let invalid := (((((isNan a) || (isNan b)) || (isNan c)) || (pi && (((mantissa a) == (0 : Bits64)) || ((mantissa b) == (0 : Bits64))))) || ((pi && ci) && (pn != cn)))
  let prod := (((narrow 4198 (mantissa a)) * (narrow 4198 (mantissa b))) <<< ((fieldShift a) + (fieldShift b)))
  let accum := ((narrow 4198 (mantissa c)) <<< ((fieldShift c) + (1074 : Word)))
  let mag := (if (pn == cn) then (prod + accum) else (if (ult prod accum) then (accum - prod) else (prod - accum)))
  let neg := (if (pn == cn) then pn else (if (prod == accum) then false else (if (ult prod accum) then cn else pn)))
  (if invalid then (9221120237041090560 : Bits64) else (if pi then (signedInfinity pn) else (if ci then (signedInfinity cn) else (packMagnitude mag neg))))

def chain (a b : Nat → Bits64) : Nat → Bits64 → Bits64
  | 0, c => c
  | j + 1, c => fma64 (a j) (b j) (chain a b j c)

def dpaPort (s : Shape) (a b : Block s.k 64) (c : Bits64) : Bits64 :=
  chain (fun j => getLane 64 j a) (fun j => getLane 64 j b) s.k c

def mma (s : Shape) (a : A s 64) (b : B s 64) (c : Tile s 64) : Tile s 64 :=
  pack 64 (s.m * s.n) (fun i =>
    chain (fun j => getLane 64 ((i / s.n) * s.k + j) a)
      (fun j => getLane 64 (j * s.n + i % s.n) b) s.k (getLane 64 i c))

end TensorCore.FMA64RTL

namespace TensorCore.FMA64RTL
def chainUsing (step : Bits64 → Bits64 → Bits64 → Bits64)
    (stages : RTLGeometry.Stages) (a b : Nat → Bits64) (c : Bits64) : Bits64 :=
  stages.foldl (fun carry (i, j) => step (a i) (b j) carry) c

abbrev chainVia := chainUsing fma64

def dpaUsing (step : Bits64 → Bits64 → Bits64 → Bits64)
    (s : Shape) (stages : RTLGeometry.Stages) (a b : Block s.k 64) (c : Bits64) : Bits64 :=
  chainUsing step stages (fun i => getLane 64 i a) (fun i => getLane 64 i b) c

def mmaUsing (step : Bits64 → Bits64 → Bits64 → Bits64)
    (s : Shape) (stages : RTLGeometry.Stages) (cells : RTLGeometry.Cells)
    (a : A s 64) (b : B s 64) (c : Tile s 64) : Tile s 64 :=
  pack 64 (s.m*s.n) (fun i =>
    let (r, col, d) := RTLGeometry.CellAt cells i
    chainUsing step stages (fun k => getLane 64 (r*s.k+k) a) (fun k => getLane 64 (k*s.n+col) b)
      (getLane 64 d c))

abbrev dpaVia := dpaUsing fma64
abbrev mmaVia := mmaUsing fma64

end TensorCore.FMA64RTL

namespace TensorCore

private theorem leading_refines (x : Wide) : FMA64RTL.leadingIndex x = FMA64.leading x := rfl

private theorem fraction_refines (x : Bits64) : FMA64RTL.fraction x = FMA64.frac x := rfl

private theorem inf_bits_refine (n : Bool) : FMA64RTL.signedInfinity n = FMA64.infinity n := rfl

private theorem encode_refines (m : Wide) (n : Bool) : FMA64RTL.packMagnitude m n = FMA64.encode m n := by
  simp only [FMA64RTL.packMagnitude, FMA64.encode, leading_refines, fraction_refines, inf_bits_refine]

theorem fma64_refines (a b c : Bits64) : FMA64RTL.fma64 a b c = FMA64.fma a b c := by
  simp only [FMA64RTL.fma64, FMA64.fma, encode_refines, inf_bits_refine]
  rfl

private theorem fma_chain_fold (a b : Nat → Bits64) (k : Nat) (c : Bits64) :
    FMA64RTL.chain a b k c = FMA64.dot k a b c := by
  induction k with
  | zero => rfl
  | succ k ih =>
    unfold FMA64.dot at *
    rw [List.range_succ, List.foldl_append]
    simp only [FMA64RTL.chain, List.foldl_cons, List.foldl_nil, fma64_refines, ih]

theorem fma_dpa_refines (s : Shape) (a b : Block s.k 64) (c : Bits64) :
    FMA64RTL.dpaPort s a b c = FMA64.dpaPort s a b c := by
  simp only [FMA64RTL.dpaPort, FMA64.dpaPort, fma_chain_fold]

theorem fma_mma_refines (s : Shape) (a : A s 64) (b : B s 64) (c : Tile s 64) :
    FMA64RTL.mma s a b c = FMA64.mma s a b c := by
  simp only [FMA64RTL.mma, FMA64.mma, fma_chain_fold]

end TensorCore

namespace TensorCore

private theorem fma_chainVia (a b : Nat → Bits64) (n : Nat) (c : Bits64) :
    FMA64RTL.chainVia (RTLGeometry.linearStages n 1) a b c = FMA64RTL.chain a b n c := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold FMA64RTL.chainVia FMA64RTL.chainUsing RTLGeometry.linearStages at *
    simp only [Nat.mul_one] at ih
    rw [List.range_succ, List.map_append, List.foldl_append]
    simp only [List.map_cons, List.map_nil, List.foldl_cons, List.foldl_nil, FMA64RTL.chain, ih, Nat.mul_one]

theorem fma_dpaVia_refines (s : Shape) (a b : Block s.k 64) (c : Bits64) :
    FMA64RTL.dpaVia s (RTLGeometry.linearStages s.k 1) a b c = FMA64.dpaPort s a b c := by
  rw [← fma_dpa_refines]
  simp only [FMA64RTL.dpaVia, FMA64RTL.dpaUsing, FMA64RTL.dpaPort, fma_chainVia]

theorem fma_mmaVia_refines (s : Shape) (a : A s 64) (b : B s 64) (c : Tile s 64) :
    FMA64RTL.mmaVia s (RTLGeometry.linearStages s.k 1) (RTLGeometry.matrixCells s) a b c = FMA64.mma s a b c := by
  rw [← fma_mma_refines]
  unfold FMA64RTL.mmaVia FMA64RTL.mmaUsing FMA64RTL.mma
  apply RTLGeometry.pack_congr
  intro i hi
  rw [RTLGeometry.cellAt_matrix _ _ hi]
  simp only [fma_chainVia]

end TensorCore
