import TensorCore.Arithmetic.FMA

namespace TensorCore.RTXBlackwell.dmma_8x8x4.LeanRTL
open TensorCore

namespace Arithmetic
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

end Arithmetic

def shape : Shape := ⟨8, 8, 4⟩
def stages : RTLGeometry.Stages := [(0, 0), (1, 1), (2, 2), (3, 3)]
def cells : RTLGeometry.Cells := [
  (0, 0, 0), (0, 1, 1), (0, 2, 2), (0, 3, 3), (0, 4, 4), (0, 5, 5), (0, 6, 6), (0, 7, 7),
  (1, 0, 8), (1, 1, 9), (1, 2, 10), (1, 3, 11), (1, 4, 12), (1, 5, 13), (1, 6, 14), (1, 7, 15),
  (2, 0, 16), (2, 1, 17), (2, 2, 18), (2, 3, 19), (2, 4, 20), (2, 5, 21), (2, 6, 22), (2, 7, 23),
  (3, 0, 24), (3, 1, 25), (3, 2, 26), (3, 3, 27), (3, 4, 28), (3, 5, 29), (3, 6, 30), (3, 7, 31),
  (4, 0, 32), (4, 1, 33), (4, 2, 34), (4, 3, 35), (4, 4, 36), (4, 5, 37), (4, 6, 38), (4, 7, 39),
  (5, 0, 40), (5, 1, 41), (5, 2, 42), (5, 3, 43), (5, 4, 44), (5, 5, 45), (5, 6, 46), (5, 7, 47),
  (6, 0, 48), (6, 1, 49), (6, 2, 50), (6, 3, 51), (6, 4, 52), (6, 5, 53), (6, 6, 54), (6, 7, 55),
  (7, 0, 56), (7, 1, 57), (7, 2, 58), (7, 3, 59), (7, 4, 60), (7, 5, 61), (7, 6, 62), (7, 7, 63)
]

abbrev fmaRTL := Arithmetic.fma64
abbrev dpaRTL := FMA64RTL.dpaUsing Arithmetic.fma64 shape stages
abbrev mmaRTL := FMA64RTL.mmaUsing Arithmetic.fma64 shape stages cells

end TensorCore.RTXBlackwell.dmma_8x8x4.LeanRTL
