import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.AdaLovelace.qmma_16832_f32_e5m2_e5m2.LeanRTL
open TensorCore

namespace Arithmetic
open BitVec (ult ule)

def maximum (x : Word) (y : Word) : Word :=
  (if (ult x y) then y else x)

def lowMask (n : Word) : Word :=
  (((1 : Word) <<< n) - (1 : Word))

def decode (bits : Word) (eb : Word) (fb : Word) (drop : Word) (topFinite : Bool) : Term :=
  let ex := ((bits >>> (fb + drop)) &&& (lowMask eb))
  let fr := ((bits >>> drop) &&& (lowMask fb))
  let bias := (lowMask (eb - (1 : Word)))
  let special := (ex == (lowMask eb))
  let mag := (if (ex == (0 : Word)) then fr else (((1 : Word) <<< fb) ||| fr))
  let expo := (((maximum (1 : Word) ex) + (256 : Word)) - bias)
  let neg := (((bits >>> ((eb + fb) + drop)) &&& (1 : Word)) != (0 : Word))
  ⟨mag, expo, neg, (special && (if topFinite then (fr == (lowMask fb)) else (fr != (0 : Word)))), ((special && (!topFinite)) && (fr == (0 : Word)))⟩

def rescale (x : Word) (fromFrac : Word) (toFrac : Word) : Word :=
  (if (ule fromFrac toFrac) then (x <<< (toFrac - fromFrac)) else (x >>> (fromFrac - toFrac)))

def carryTerm (c : Term) (fb : Word) (F : Word) (zeroExp : Word) : Term :=
  ⟨(rescale c.mag fb F), (if (c.mag == (0 : Word)) then zeroExp else c.expo), c.neg, c.isNan, c.isInf⟩

def productTerm (a : Term) (b : Term) (fracSum : Word) (F : Word) (zeroExp : Word) : Term :=
  let mag := (a.mag * b.mag)
  let expo := (if (mag == (0 : Word)) then zeroExp else ((a.expo + b.expo) - (256 : Word)))
  let invalid := (((a.isNan || b.isNan) || (a.isInf && (b.mag == (0 : Word)))) || (b.isInf && (a.mag == (0 : Word))))
  ⟨(rescale mag fracSum F), expo, (a.neg != b.neg), invalid, (a.isInf || b.isInf)⟩

def specialFlags (t : Term) : Word :=
  (if t.isNan then (1 : Word) else (if t.isInf then (if t.neg then (4 : Word) else (2 : Word)) else (0 : Word)))

def aligned (t : Term) (emax : Word) : Word :=
  let mag := (t.mag >>> (emax - t.expo))
  (if t.neg then ((0 : Word) - mag) else mag)

def topBit (x : Word) : Word :=
  let high16 := (ule (65536 : Word) x)
  let a := (if high16 then (x >>> (16 : Word)) else x)
  let high8 := (ule (256 : Word) a)
  let b := (if high8 then (a >>> (8 : Word)) else a)
  let high4 := (ule (16 : Word) b)
  let c := (if high4 then (b >>> (4 : Word)) else b)
  let high2 := (ule (4 : Word) c)
  let d := (if high2 then (c >>> (2 : Word)) else c)
  (((((if high16 then (16 : Word) else (0 : Word)) ||| (if high8 then (8 : Word) else (0 : Word))) ||| (if high4 then (4 : Word) else (0 : Word))) ||| (if high2 then (2 : Word) else (0 : Word))) ||| (if (ule (2 : Word) d) then (1 : Word) else (0 : Word)))

def quantize (mag : Word) (source : Word) (target : Word) (rne : Bool) : Word :=
  let sh := (target - source)
  let kept := (mag >>> sh)
  let guardPos := (sh - (1 : Word))
  let guardBit := (((mag >>> guardPos) &&& (1 : Word)) != (0 : Word))
  let sticky := ((mag &&& (lowMask guardPos)) != (0 : Word))
  let increment := ((rne && guardBit) && (sticky || ((kept &&& (1 : Word)) != (0 : Word))))
  (if (ule target source) then (mag <<< (source - target)) else (kept + (if increment then (1 : Word) else (0 : Word))))

def encodeFinite (sumBits : Word) (emax : Word) (eb : Word) (fb : Word) (precision : Word) (F : Word) (rne : Bool) : Word :=
  let neg := (ule (2147483648 : Word) sumBits)
  let mag := (if neg then ((0 : Word) - sumBits) else sumBits)
  let bias := (lowMask (eb - (1 : Word)))
  let sigBit := ((1 : Word) <<< precision)
  let peak := (((topBit mag) + emax) - F)
  let scale := (maximum peak ((257 : Word) - bias))
  let rounded := (quantize mag (emax + precision) (scale + F) rne)
  let carry := (ule (sigBit <<< (1 : Word)) rounded)
  let sig := (if carry then (rounded >>> (1 : Word)) else rounded)
  let ee := (((scale - (256 : Word)) + bias) + (if carry then (1 : Word) else (0 : Word)))
  let signBits := (if neg then ((1 : Word) <<< (eb + fb)) else (0 : Word))
  let ex := (if (ult sig sigBit) then (0 : Word) else ee)
  (if (sig == (0 : Word)) then (0 : Word) else (if (ule (lowMask eb) ee) then (signBits ||| ((lowMask eb) <<< fb)) else ((signBits ||| (ex <<< fb)) ||| ((sig &&& (lowMask precision)) <<< (fb - precision)))))

def finish (sumBits : Word) (emax : Word) (flags : Word) (eb : Word) (fb : Word) (precision : Word) (F : Word) (rne : Bool) : Word :=
  let infBits := ((lowMask eb) <<< fb)
  (if (((flags &&& (1 : Word)) != (0 : Word)) || ((flags &&& (6 : Word)) == (6 : Word))) then (lowMask (eb + fb)) else (if (flags == (2 : Word)) then infBits else (if (flags == (4 : Word)) then (infBits ||| ((1 : Word) <<< (eb + fb))) else (encodeFinite sumBits emax eb fb precision F rne))))

def fdpa (p : Profile) (a b : Nat → Word) (c : Word) : Word :=
  let carry := carryTerm (decode c p.c.eb p.c.fb 0 false) p.c.fb p.fraction p.zeroExp
  let products := (List.range p.l).map (fun i =>
    productTerm (decode (a i) p.a.eb p.a.fb p.a.drop p.a.topFinite)
      (decode (b i) p.b.eb p.b.fb p.b.drop p.b.topFinite)
      (p.a.fb + p.b.fb) p.fraction p.zeroExp)
  let summary := products.foldl
    (fun s t => (maximum s.1 t.expo, s.2 ||| specialFlags t)) (carry.expo, specialFlags carry)
  let sumBits := products.foldl (fun s t => s + aligned t summary.1) (aligned carry summary.1)
  finish sumBits summary.1 summary.2 p.d.eb p.d.fb p.resultFrac p.fraction p.rne

end Arithmetic

def shape : Shape := ⟨16, 8, 32⟩
def stages : RTLGeometry.Stages := [(0, 0), (16, 16)]
def cells : RTLGeometry.Cells := [
  (0, 0, 0), (0, 1, 1), (0, 2, 2), (0, 3, 3), (0, 4, 4), (0, 5, 5), (0, 6, 6), (0, 7, 7),
  (1, 0, 8), (1, 1, 9), (1, 2, 10), (1, 3, 11), (1, 4, 12), (1, 5, 13), (1, 6, 14), (1, 7, 15),
  (2, 0, 16), (2, 1, 17), (2, 2, 18), (2, 3, 19), (2, 4, 20), (2, 5, 21), (2, 6, 22), (2, 7, 23),
  (3, 0, 24), (3, 1, 25), (3, 2, 26), (3, 3, 27), (3, 4, 28), (3, 5, 29), (3, 6, 30), (3, 7, 31),
  (4, 0, 32), (4, 1, 33), (4, 2, 34), (4, 3, 35), (4, 4, 36), (4, 5, 37), (4, 6, 38), (4, 7, 39),
  (5, 0, 40), (5, 1, 41), (5, 2, 42), (5, 3, 43), (5, 4, 44), (5, 5, 45), (5, 6, 46), (5, 7, 47),
  (6, 0, 48), (6, 1, 49), (6, 2, 50), (6, 3, 51), (6, 4, 52), (6, 5, 53), (6, 6, 54), (6, 7, 55),
  (7, 0, 56), (7, 1, 57), (7, 2, 58), (7, 3, 59), (7, 4, 60), (7, 5, 61), (7, 6, 62), (7, 7, 63),
  (8, 0, 64), (8, 1, 65), (8, 2, 66), (8, 3, 67), (8, 4, 68), (8, 5, 69), (8, 6, 70), (8, 7, 71),
  (9, 0, 72), (9, 1, 73), (9, 2, 74), (9, 3, 75), (9, 4, 76), (9, 5, 77), (9, 6, 78), (9, 7, 79),
  (10, 0, 80), (10, 1, 81), (10, 2, 82), (10, 3, 83), (10, 4, 84), (10, 5, 85), (10, 6, 86), (10, 7, 87),
  (11, 0, 88), (11, 1, 89), (11, 2, 90), (11, 3, 91), (11, 4, 92), (11, 5, 93), (11, 6, 94), (11, 7, 95),
  (12, 0, 96), (12, 1, 97), (12, 2, 98), (12, 3, 99), (12, 4, 100), (12, 5, 101), (12, 6, 102), (12, 7, 103),
  (13, 0, 104), (13, 1, 105), (13, 2, 106), (13, 3, 107), (13, 4, 108), (13, 5, 109), (13, 6, 110), (13, 7, 111),
  (14, 0, 112), (14, 1, 113), (14, 2, 114), (14, 3, 115), (14, 4, 116), (14, 5, 117), (14, 6, 118), (14, 7, 119),
  (15, 0, 120), (15, 1, 121), (15, 2, 122), (15, 3, 123), (15, 4, 124), (15, 5, 125), (15, 6, 126), (15, 7, 127)
]
def profile : Profile := ⟨shape, ⟨8, 5, 2, 0, false⟩, ⟨8, 5, 2, 0, false⟩, ⟨32, 8, 23, 0, false⟩, ⟨32, 8, 23, 0, false⟩, 16, 2, 13, 13, 124, false⟩

abbrev fdpaRTL := TFDPARTL.fdpaUsing Arithmetic.fdpa profile
abbrev dpaRTL := TFDPARTL.dpaUsing Arithmetic.fdpa profile stages
abbrev mmaRTL := TFDPARTL.mmaUsing Arithmetic.fdpa profile stages cells

end TensorCore.AdaLovelace.qmma_16832_f32_e5m2_e5m2.LeanRTL
