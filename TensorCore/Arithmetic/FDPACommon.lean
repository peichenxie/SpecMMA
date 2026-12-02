import TensorCore.Basic.Common
import TensorCore.Basic.Pipeline

namespace TensorCore.WideMMA

structure Term64 where
  mag : Bits64
  expo : Word
  neg : Bool
  isNan : Bool
  isInf : Bool

structure Profile where
  shape : Shape
  a : Format
  b : Format
  c : Format
  d : Format
  lanes : Nat
  fraction : Word
  zeroExp : Word
  rne : Bool
  scaleBlock : Nat
  ue4m3 : Bool

def Profile.scaleCount (p : Profile) : Nat := if p.scaleBlock == 0 then 0 else p.shape.k / p.scaleBlock

abbrev ScalesA (p : Profile) := BitVec (p.shape.m * p.scaleCount * 8)
abbrev ScalesB (p : Profile) := BitVec (p.scaleCount * p.shape.n * 8)

def maximum (x y : Word) : Word := if x.ult y then y else x
def mask (n : Word) : Word := ((1 : Word) <<< n) - 1

/-- Exponents use a common offset of 1024, including for zero terms. -/
def decode (bits eb fb drop : Word) (topFinite allFinite : Bool) : Term64 :=
  let e := (bits >>> (fb + drop)) &&& mask eb
  let f := (bits >>> drop) &&& mask fb
  let m := if e == 0 then f else ((1 : Word) <<< fb) ||| f
  let h := maximum 1 e + 1024 - mask (eb - 1)
  let neg := ((bits >>> (eb + fb + drop)) &&& 1) != 0
  let special := !allFinite && e == mask eb
  ⟨narrow 64 m, h, neg, special && (if topFinite then f == mask fb else f != 0),
    special && !topFinite && f == 0⟩

def scaleDecode (raw : Word) (ue4m3 : Bool) : Term64 :=
  let s := decode (raw &&& 127) 4 3 0 true false
  ⟨if ue4m3 then s.mag else 1, if ue4m3 then s.expo else raw + 897, false,
    if ue4m3 then s.isNan else raw == 255, false⟩

def rescale (m : Bits64) (source target : Word) : Bits64 :=
  if source.ule target then m <<< (target - source) else m >>> (source - target)

def carryTerm (c : Term64) (fb F zeroExp : Word) : Term64 :=
  ⟨rescale c.mag fb F, if c.mag == 0 then zeroExp else c.expo, c.neg, c.isNan, c.isInf⟩

def laneTerm (a b alpha beta : Term64) (fracSum F zeroExp : Word) : Term64 :=
  let m := a.mag * b.mag
  let e := if m == 0 then zeroExp else a.expo + b.expo + alpha.expo + beta.expo - 3072
  let invalid := a.isNan || b.isNan || (a.isInf && b.mag == 0) || (b.isInf && a.mag == 0) ||
    alpha.isNan || beta.isNan
  ⟨rescale m fracSum F, e, a.neg != b.neg, invalid, a.isInf || b.isInf⟩

def signedMag (mag : Bits64) (neg : Bool) : Bits64 := if neg then 0 - mag else mag

def specialFlags (t : Term64) : Word :=
  if t.isNan then 1 else if t.isInf then (if t.neg then 4 else 2) else 0

def aligned (t : Term64) (e : Word) : Bits64 :=
  signedMag (t.mag >>> (e - t.expo)) t.neg

def topBit (x : Bits64) : Word :=
  ([32, 16, 8, 4, 2, 1] : List Word).foldl (fun (count, value) step =>
    let high := value >>> step
    (count + (if high == 0 then 0 else step), if high == 0 then value else high)) (0, x) |>.1

def quantize (mag : Bits64) (source target : Word) (rne : Bool) : Bits64 :=
  if target.ule source then mag <<< (source - target)
  else
    let shift := target - source
    let guardPos := shift - 1
    let kept := mag >>> shift
    let guardBit := ((mag >>> guardPos) &&& 1) != 0
    let sticky := (mag &&& (((1 : Bits64) <<< guardPos) - 1)) != 0
    kept + (if rne && guardBit && (sticky || (kept &&& 1) != 0) then 1 else 0)

def encodeFinite (sum : Bits64) (emax eb fb F : Word) (rne : Bool) : Word :=
  let neg := (9223372036854775808 : Bits64).ule sum
  let mag := signedMag sum neg
  let bias := mask (eb - 1)
  let hidden := (1 : Bits64) <<< fb
  let scale := maximum (topBit mag + emax - F) (1025 - bias)
  let rounded := quantize mag (emax + fb) (scale + F) rne
  let carry := (hidden <<< (1 : Word)).ule rounded
  let sig := if carry then rounded >>> (1 : Word) else rounded
  let code := scale - 1024 + bias + (if carry then 1 else 0)
  let sign := if neg then (1 : Word) <<< (eb + fb) else 0
  let ex := if sig.ult hidden then 0 else code
  if sig == 0 then 0
  else if (mask eb).ule code then sign ||| (mask eb <<< fb)
  else sign ||| (ex <<< fb) ||| (narrow 32 sig &&& mask fb)

def finish (sum : Bits64) (emax flags eb fb F : Word) (rne : Bool) : Word :=
  let inf := mask eb <<< fb
  if (flags &&& 1) != 0 || (flags &&& 6) == 6 then mask (eb + fb)
  else if flags == 2 then inf
  else if flags == 4 then inf ||| ((1 : Word) <<< (eb + fb))
  else encodeFinite sum emax eb fb F rne

structure Arithmetic where
  decode : Word → Word → Word → Word → Bool → Bool → Term64
  carryTerm : Term64 → Word → Word → Word → Term64
  maximum : Word → Word → Word
  specialFlags : Term64 → Word
  aligned : Term64 → Word → Bits64
  finish : Bits64 → Word → Word → Word → Word → Word → Bool → Word

def reference : Arithmetic :=
  ⟨decode, carryTerm, maximum, specialFlags, aligned, finish⟩

structure Prepared where
  carry : Term64
  terms : List Term64

abbrev Accumulated := Bits64 × Word × Word

def decodeOperand (u : Arithmetic) (fmt : Format) (bits : Word) : Term64 :=
  u.decode bits fmt.eb fmt.fb fmt.drop fmt.topFinite (fmt.eb.ule 3)

abbrev LaneProduct := Term64 → Term64 → Term64 → Term64 → Word → Word → Word → Term64

def laneProducts (u : Arithmetic) (product : LaneProduct) (p : Profile) (alpha beta : Term64)
    (a b : Nat → Word) : List Term64 :=
  (List.range p.lanes).map fun i =>
    product (decodeOperand u p.a (a i)) (decodeOperand u p.b (b i)) alpha beta
      (p.a.fb + p.b.fb) p.fraction p.zeroExp

def withAccumulator (u : Arithmetic) (p : Profile) (c : Word) (terms : List Term64) : Prepared :=
  ⟨u.carryTerm (decodeOperand u p.c c) p.c.fb p.fraction p.zeroExp, terms⟩

abbrev Preparation :=
  (Nat → Word) → (Nat → Word) → Word → (Nat → Word) → (Nat → Word) → Prepared

def accumulate (u : Arithmetic) (t : Prepared) : Accumulated :=
  let summary := t.terms.foldl (fun (e, f) x => (u.maximum e x.expo, f ||| u.specialFlags x))
    (t.carry.expo, u.specialFlags t.carry)
  ⟨t.terms.foldl (fun sum x => sum + u.aligned x summary.1) (u.aligned t.carry summary.1), summary⟩

def encode (u : Arithmetic) (p : Profile) (s : Accumulated) : Word :=
  u.finish s.1 s.2.1 s.2.2 p.d.eb p.d.fb p.fraction p.rne

def fdpaPort (u : Arithmetic) (p : Profile) (prepare : Preparation) (a : Block p.lanes p.a.bits)
    (b : Block p.lanes p.b.bits) (c : BitVec p.c.bits) (alpha beta : Block p.scaleCount 8) :
    BitVec p.d.bits :=
  let terms := prepare (fun j => lane p.a.bits j a) (fun j => lane p.b.bits j b)
    (narrow 32 c) (fun j => lane 8 j alpha) (fun j => lane 8 j beta)
  narrow p.d.bits (encode u p (accumulate u terms))

def prepareCell (p : Profile) (prepare : Preparation) (a : A p.shape p.a.bits)
    (b : B p.shape p.b.bits) (c : Tile p.shape p.c.bits) (alpha : ScalesA p) (beta : ScalesB p)
    (r s ci : Nat) : Prepared :=
  prepare (fun j => lane p.a.bits (r*p.shape.k+j) a)
    (fun j => lane p.b.bits (j*p.shape.n+s) b) (lane p.c.bits ci c)
    (fun j => lane 8 (r*p.scaleCount+j) alpha) (fun j => lane 8 (j*p.shape.n+s) beta)

def mma (u : Arithmetic) (p : Profile) (prepare : Preparation)
    (a : A p.shape p.a.bits) (b : B p.shape p.b.bits) (c : Tile p.shape p.c.bits)
    (alpha : ScalesA p) (beta : ScalesB p) : Tile p.shape p.d.bits :=
  pack p.d.bits (p.shape.m*p.shape.n) (fun i =>
    encode u p (accumulate u (prepareCell p prepare a b c alpha beta (i/p.shape.n) (i%p.shape.n) i)))

structure DotRequest (p : Profile) where
  a : Block p.lanes p.a.bits
  b : Block p.lanes p.b.bits
  c : BitVec p.c.bits
  alpha : Block p.scaleCount 8
  beta : Block p.scaleCount 8

def dotExecute (p : Profile) (prepare : Preparation) (x : DotRequest p) : BitVec p.d.bits :=
  fdpaPort reference p prepare x.a x.b x.c x.alpha x.beta

structure Request (p : Profile) where
  a : A p.shape p.a.bits
  b : B p.shape p.b.bits
  c : Tile p.shape p.c.bits
  alpha : ScalesA p
  beta : ScalesB p

def execute (p : Profile) (prepare : Preparation) (x : Request p) : Tile p.shape p.d.bits :=
  mma reference p prepare x.a x.b x.c x.alpha x.beta

end TensorCore.WideMMA

namespace TensorCore.WideMMA.RTL
open BitVec (ult ule)

def maximum (x : Word) (y : Word) : Word :=
  (if (ult x y) then y else x)

def mask (n : Word) : Word :=
  (((1 : Word) <<< n) - (1 : Word))

def decode (bits : Word) (eb : Word) (fb : Word) (drop : Word) (topFinite : Bool) (allFinite : Bool) : Term64 :=
  let e := ((bits >>> (fb + drop)) &&& (mask eb))
  let f := ((bits >>> drop) &&& (mask fb))
  let m := (if (e == (0 : Word)) then f else (((1 : Word) <<< fb) ||| f))
  let h := (((maximum (1 : Word) e) + (1024 : Word)) - (mask (eb - (1 : Word))))
  let neg := (((bits >>> ((eb + fb) + drop)) &&& (1 : Word)) != (0 : Word))
  let special := ((!allFinite) && (e == (mask eb)))
  ⟨(narrow 64 m), h, neg, (special && (if topFinite then (f == (mask fb)) else (f != (0 : Word)))), ((special && (!topFinite)) && (f == (0 : Word)))⟩

def scaleDecode (raw : Word) (ue4m3 : Bool) : Term64 :=
  let s := (decode (raw &&& (127 : Word)) (4 : Word) (3 : Word) (0 : Word) true false)
  ⟨(if ue4m3 then s.mag else (1 : Bits64)), (if ue4m3 then s.expo else (raw + (897 : Word))), false, (if ue4m3 then s.isNan else (raw == (255 : Word))), false⟩

def rescale (m : Bits64) (fromFrac : Word) (toFrac : Word) : Bits64 :=
  (if (ule fromFrac toFrac) then (m <<< (toFrac - fromFrac)) else (m >>> (fromFrac - toFrac)))

def carryTerm (c : Term64) (fb : Word) (F : Word) (zeroExp : Word) : Term64 :=
  ⟨(rescale c.mag fb F), (if (c.mag == (0 : Bits64)) then zeroExp else c.expo), c.neg, c.isNan, c.isInf⟩

def laneTerm (a : Term64) (b : Term64) (alpha : Term64) (beta : Term64) (fracSum : Word) (F : Word) (zeroExp : Word) : Term64 :=
  let m := (a.mag * b.mag)
  let e := (if (m == (0 : Bits64)) then zeroExp else ((((a.expo + b.expo) + alpha.expo) + beta.expo) - (3072 : Word)))
  let invalid := (((((a.isNan || b.isNan) || (a.isInf && (b.mag == (0 : Bits64)))) || (b.isInf && (a.mag == (0 : Bits64)))) || alpha.isNan) || beta.isNan)
  ⟨(rescale m fracSum F), e, (a.neg != b.neg), invalid, (a.isInf || b.isInf)⟩

def signedMag (mag : Bits64) (neg : Bool) : Bits64 :=
  (if neg then ((0 : Bits64) - mag) else mag)

def specialFlags (t : Term64) : Word :=
  (if t.isNan then (1 : Word) else (if t.isInf then (if t.neg then (4 : Word) else (2 : Word)) else (0 : Word)))

def aligned (t : Term64) (emax : Word) : Bits64 :=
  (signedMag (t.mag >>> (emax - t.expo)) t.neg)

def topBit (x : Bits64) : Word :=
  let hi32 := (x >>> (32 : Word))
  let a := (if (hi32 == (0 : Bits64)) then x else hi32)
  let hi16 := (a >>> (16 : Word))
  let b := (if (hi16 == (0 : Bits64)) then a else hi16)
  let hi8 := (b >>> (8 : Word))
  let c := (if (hi8 == (0 : Bits64)) then b else hi8)
  let hi4 := (c >>> (4 : Word))
  let d := (if (hi4 == (0 : Bits64)) then c else hi4)
  let hi2 := (d >>> (2 : Word))
  let e := (if (hi2 == (0 : Bits64)) then d else hi2)
  let hi1 := (e >>> (1 : Word))
  ((((((if (hi32 == (0 : Bits64)) then (0 : Word) else (32 : Word)) + (if (hi16 == (0 : Bits64)) then (0 : Word) else (16 : Word))) + (if (hi8 == (0 : Bits64)) then (0 : Word) else (8 : Word))) + (if (hi4 == (0 : Bits64)) then (0 : Word) else (4 : Word))) + (if (hi2 == (0 : Bits64)) then (0 : Word) else (2 : Word))) + (if (hi1 == (0 : Bits64)) then (0 : Word) else (1 : Word)))

def quantize (mag : Bits64) (source : Word) (target : Word) (rne : Bool) : Bits64 :=
  let shift := (target - source)
  let guardPos := (shift - (1 : Word))
  let kept := (mag >>> shift)
  let guardBit := (((mag >>> guardPos) &&& (1 : Bits64)) != (0 : Bits64))
  let sticky := ((mag &&& (((1 : Bits64) <<< guardPos) - (1 : Bits64))) != (0 : Bits64))
  (if (ule target source) then (mag <<< (source - target)) else (kept + (if ((rne && guardBit) && (sticky || ((kept &&& (1 : Bits64)) != (0 : Bits64)))) then (1 : Bits64) else (0 : Bits64))))

def encodeFinite (sum : Bits64) (emax : Word) (eb : Word) (fb : Word) (F : Word) (rne : Bool) : Word :=
  let neg := (ule (9223372036854775808 : Bits64) sum)
  let mag := (signedMag sum neg)
  let bias := (mask (eb - (1 : Word)))
  let hidden := ((1 : Bits64) <<< fb)
  let scale := (maximum (((topBit mag) + emax) - F) ((1025 : Word) - bias))
  let rounded := (quantize mag (emax + fb) (scale + F) rne)
  let carry := (ule (hidden <<< (1 : Word)) rounded)
  let sig := (if carry then (rounded >>> (1 : Word)) else rounded)
  let code := (((scale - (1024 : Word)) + bias) + (if carry then (1 : Word) else (0 : Word)))
  let signBits := (if neg then ((1 : Word) <<< (eb + fb)) else (0 : Word))
  let ex := (if (ult sig hidden) then (0 : Word) else code)
  (if (sig == (0 : Bits64)) then (0 : Word) else (if (ule (mask eb) code) then (signBits ||| ((mask eb) <<< fb)) else ((signBits ||| (ex <<< fb)) ||| ((narrow 32 sig) &&& (mask fb)))))

def finish (sum : Bits64) (emax : Word) (flags : Word) (eb : Word) (fb : Word) (F : Word) (rne : Bool) : Word :=
  let infBits := ((mask eb) <<< fb)
  (if (((flags &&& (1 : Word)) != (0 : Word)) || ((flags &&& (6 : Word)) == (6 : Word))) then (mask (eb + fb)) else (if (flags == (2 : Word)) then infBits else (if (flags == (4 : Word)) then (infBits ||| ((1 : Word) <<< (eb + fb))) else (encodeFinite sum emax eb fb F rne))))

def arithmetic : Arithmetic :=
  ⟨decode, carryTerm, maximum, specialFlags, aligned, finish⟩

private theorem same_decode : decode = WideMMA.decode := rfl
private theorem same_carryTerm : carryTerm = WideMMA.carryTerm := rfl
private theorem same_maximum : maximum = WideMMA.maximum := rfl
private theorem same_specialFlags : specialFlags = WideMMA.specialFlags := rfl
private theorem same_aligned : aligned = WideMMA.aligned := rfl

theorem scaleDecode_matches : scaleDecode = WideMMA.scaleDecode := rfl
theorem laneTerm_matches : laneTerm = WideMMA.laneTerm := rfl

private theorem same_topBit : topBit = WideMMA.topBit := by
  funext x
  simp [topBit, WideMMA.topBit]

private theorem same_encodeFinite : encodeFinite = WideMMA.encodeFinite := by
  unfold encodeFinite WideMMA.encodeFinite
  simp only [same_topBit]
  rfl

private theorem same_finish : finish = WideMMA.finish := by
  unfold finish WideMMA.finish
  simp only [same_encodeFinite]
  rfl

theorem arithmetic_matches : arithmetic = reference := by
  unfold arithmetic reference
  rw [same_decode, same_carryTerm, same_maximum, same_specialFlags, same_aligned, same_finish]

end TensorCore.WideMMA.RTL

namespace TensorCore.WideMMA.Pipeline

structure DotState (p : Profile) where
  input : DotRequest p
  terms : Prepared
  aligned : Accumulated
  d : BitVec p.d.bits

def dotStep (u : Arithmetic) (p : Profile) (prepare : Preparation)
    (s : DotState p) (x : DotRequest p) : DotState p :=
  let i := s.input
  ⟨x, prepare (fun j => lane p.a.bits j i.a) (fun j => lane p.b.bits j i.b)
       (narrow 32 i.c) (fun j => lane 8 j i.alpha) (fun j => lane 8 j i.beta),
    accumulate u s.terms, narrow p.d.bits (encode u p s.aligned)⟩

theorem dot_after_latency (p : Profile) {rtl spec : Preparation} (h : rtl = spec)
    (s : DotState p) (x y z w : DotRequest p) :
    let step := dotStep RTL.arithmetic p rtl
    (step (step (step (step s x) y) z) w).d = dotExecute p spec x := by
  rw [RTL.arithmetic_matches, h]
  rfl

inductive Payload (p : Profile) where
  | captured (req : Request p)
  | prepared (cells : Nat → Prepared)
  | accumulated (cells : Nat → Accumulated)
  | encoded (tile : Tile p.shape p.d.bits)

def capture (p : Profile) (x : Request p) : Payload p := .captured x

def advance (u : Arithmetic) (p : Profile) (prepare : Preparation) (_ : Nat) : Payload p → Payload p
  | .captured x => .prepared fun i =>
      prepareCell p prepare x.a x.b x.c x.alpha x.beta (i/p.shape.n) (i%p.shape.n) i
  | .prepared t => .accumulated fun i => accumulate u (t i)
  | .accumulated s => .encoded (pack p.d.bits (p.shape.m*p.shape.n) (fun i => encode u p (s i)))
  | .encoded d => .encoded d

def result (p : Profile) : Payload p → Tile p.shape p.d.bits
  | .encoded d => d
  | _ => 0

theorem completes (p : Profile) {rtl spec : Preparation} (h : rtl = spec) (x : Request p) :
    OrderedPipeline.complete (advance RTL.arithmetic p rtl) (result p) 3 0 (capture p x) =
      execute p spec x := by
  rw [RTL.arithmetic_matches, h]
  rfl

end TensorCore.WideMMA.Pipeline
