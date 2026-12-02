import TensorCore.Basic.Common
import TensorCore.Arithmetic.FDPACommon
import Std.Tactic.BVDecide

namespace TensorCore

structure Term where
  mag : Word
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
  l : Nat
  groups : Nat
  fraction : Word
  resultFrac : Word
  zeroExp : Word
  rne : Bool

end TensorCore

namespace TensorCore.TFDPA

def ones (n : Word) : Word := ((1 : Word) <<< n) - 1
def maxExp (a b : Word) : Word := if a.ult b then b else a

def decode (fmt : Format) (bits : Word) : Term :=
  let e := (bits >>> (fmt.fb + fmt.drop)) &&& ones fmt.eb
  let frac := (bits >>> fmt.drop) &&& ones fmt.fb
  let bias := ones (fmt.eb - 1)
  let special := e == ones fmt.eb
  ⟨if e == 0 then frac else ((1 : Word) <<< fmt.fb) ||| frac,
   maxExp 1 e + 256 - bias,
   ((bits >>> (fmt.eb + fmt.fb + fmt.drop)) &&& 1) != 0,
   special && (if fmt.topFinite then frac == ones fmt.fb else frac != 0),
   special && !fmt.topFinite && frac == 0⟩

def rescale (m source target : Word) : Word :=
  if source.ule target then m <<< (target - source) else m >>> (source - target)

def accumulator (p : Profile) (c : Word) : Term :=
  let t := decode {p.c with drop := 0, topFinite := false} c
  ⟨rescale t.mag p.c.fb p.fraction, if t.mag == 0 then p.zeroExp else t.expo,
    t.neg, t.isNan, t.isInf⟩

def product (p : Profile) (a b : Word) : Term :=
  let x := decode p.a a
  let y := decode p.b b
  let m := x.mag * y.mag
  ⟨rescale m (p.a.fb + p.b.fb) p.fraction,
    if m == 0 then p.zeroExp else x.expo + y.expo - 256, x.neg != y.neg,
    x.isNan || y.isNan || (x.isInf && y.mag == 0) || (y.isInf && x.mag == 0),
    x.isInf || y.isInf⟩

def align (emax : Word) (t : Term) : Word :=
  let q := t.mag >>> (emax - t.expo)
  if t.neg then 0 - q else q

def flags (t : Term) : Word :=
  if t.isNan then 1 else if t.isInf then (if t.neg then 4 else 2) else 0

/-- Index of the highest set bit. Its value for the zero word is zero. -/
def msb (x : Word) : Word :=
  if x == 0 then 0 else 31 - x.clz

/-- Quantize unsigned magnitude with an independent midpoint test.
    For right shifts >= 33, both the result and the rounding increment are zero. -/
def quantize (mag source target : Word) (rne : Bool) : Word :=
  if target.ule source then mag <<< (source - target)
  else
    let shift := target - source
    let q := mag >>> shift
    let midpoint := (1 : Word) <<< (shift - 1)
    let remainder := mag &&& ones shift
    if rne && shift.ule 32 &&
        (midpoint.ult remainder || (remainder == midpoint && (q &&& 1) != 0))
    then q + 1
    else q

def encodeFinite (p : Profile) (sumBits emax : Word) : Word :=
  let eb := p.d.eb
  let fb := p.d.fb
  let precision := p.resultFrac
  let sign := (2147483648 : Word).ule sumBits
  let mag := if sign then 0 - sumBits else sumBits
  let bias := ones (eb - 1)
  let hidden := (1 : Word) <<< precision
  let scale := maxExp (msb mag + emax - p.fraction) (257 - bias)
  let rounded := quantize mag (emax + precision) (scale + p.fraction) p.rne
  let carry := (hidden <<< (1 : Word)).ule rounded
  let sig := if carry then rounded >>> (1 : Word) else rounded
  let ee := scale - 256 + bias + (if carry then 1 else 0)
  let signBits := if sign then (1 : Word) <<< (eb + fb) else 0
  let ex := if sig.ult hidden then 0 else ee
  if sig == 0 then 0
  else if (ones eb).ule ee then signBits ||| (ones eb <<< fb)
  else signBits ||| (ex <<< fb) ||| ((sig &&& ones precision) <<< (fb - precision))

def finish (p : Profile) (sumBits emax status : Word) : Word :=
  let inf := ones p.d.eb <<< p.d.fb
  if (status &&& 1) != 0 || (status &&& 6) == 6 then ones (p.d.eb + p.d.fb)
  else if status == 2 then inf
  else if status == 4 then inf ||| ((1 : Word) <<< (p.d.eb + p.d.fb))
  else encodeFinite p sumBits emax

/-- One T-FDPA stage on L pairs. All products and C share a single exponent per stage. -/
def fdpa (p : Profile) (a b : Nat → Word) (c : Word) : Word :=
  let carry := accumulator p c
  let ps := (List.range p.l).map (fun i => product p (a i) (b i))
  let emax := ps.foldl (fun e t => maxExp e t.expo) carry.expo
  let status := ps.foldl (fun f t => f ||| flags t) (flags carry)
  let sumBits := ps.foldl (fun z t => z + align emax t) (align emax carry)
  finish p sumBits emax status

/-- Feed the rounded result across consecutive groups of L products. -/
def dpa (p : Profile) (a b : Nat → Word) (c : Word) : Word :=
  (List.range p.groups).foldl (fun carry j =>
    fdpa p (fun i => a (j * p.l + i)) (fun i => b (j * p.l + i)) carry) c

def fdpaPort (p : Profile) (a : Block p.l p.a.bits) (b : Block p.l p.b.bits)
    (c : BitVec p.c.bits) : BitVec p.d.bits :=
  narrow p.d.bits (fdpa p (fun i => lane p.a.bits i a) (fun i => lane p.b.bits i b) (narrow 32 c))

def dpaPort (p : Profile) (a : Block p.shape.k p.a.bits) (b : Block p.shape.k p.b.bits)
    (c : BitVec p.c.bits) : BitVec p.d.bits :=
  narrow p.d.bits (dpa p (fun i => lane p.a.bits i a) (fun i => lane p.b.bits i b) (narrow 32 c))

def element (p : Profile) (a : A p.shape p.a.bits) (b : B p.shape p.b.bits)
    (c : Tile p.shape p.c.bits) (r s : Nat) : Word :=
  dpa p (fun k => lane p.a.bits (r * p.shape.k + k) a)
    (fun k => lane p.b.bits (k * p.shape.n + s) b)
    (lane p.c.bits (r * p.shape.n + s) c)

def mma (p : Profile) (a : A p.shape p.a.bits) (b : B p.shape p.b.bits)
    (c : Tile p.shape p.c.bits) : Tile p.shape p.d.bits :=
  pack p.d.bits (p.shape.m * p.shape.n)
    (fun ix => element p a b c (ix / p.shape.n) (ix % p.shape.n))

end TensorCore.TFDPA

namespace TensorCore.TFDPARTL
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

def chain (p : Profile) (a b : Nat → Word) : Nat → Word → Word
  | 0, c => c
  | j + 1, c =>
    let carry := chain p a b j c
    fdpa p (fun i => a (j * p.l + i)) (fun i => b (j * p.l + i)) carry

def fdpaPort (p : Profile) (a : Block p.l p.a.bits) (b : Block p.l p.b.bits)
    (c : BitVec p.c.bits) : BitVec p.d.bits :=
  narrow p.d.bits (fdpa p (fun i => lane p.a.bits i a) (fun i => lane p.b.bits i b) (narrow 32 c))

def dpaPort (p : Profile) (a : Block p.shape.k p.a.bits) (b : Block p.shape.k p.b.bits)
    (c : BitVec p.c.bits) : BitVec p.d.bits :=
  narrow p.d.bits (chain p (fun i => lane p.a.bits i a) (fun i => lane p.b.bits i b)
    p.groups (narrow 32 c))

def cell (p : Profile) (a : A p.shape p.a.bits) (b : B p.shape p.b.bits)
    (c : Tile p.shape p.c.bits) (r s : Nat) : Word :=
  chain p (fun k => lane p.a.bits (r * p.shape.k + k) a)
    (fun k => lane p.b.bits (k * p.shape.n + s) b) p.groups
    (lane p.c.bits (r * p.shape.n + s) c)

def mma (p : Profile) (a : A p.shape p.a.bits) (b : B p.shape p.b.bits)
    (c : Tile p.shape p.c.bits) : Tile p.shape p.d.bits :=
  pack p.d.bits (p.shape.m * p.shape.n)
    (fun ix => cell p a b c (ix / p.shape.n) (ix % p.shape.n))

end TensorCore.TFDPARTL

namespace TensorCore.TFDPARTL

def chainUsing (step : Profile → (Nat → Word) → (Nat → Word) → Word → Word)
    (p : Profile) (stages : RTLGeometry.Stages) (a b : Nat → Word) (c : Word) : Word :=
  stages.foldl (fun carry (i, j) => step p (fun k => a (i+k)) (fun k => b (j+k)) carry) c

abbrev chainVia := chainUsing fdpa

def fdpaUsing (step : Profile → (Nat → Word) → (Nat → Word) → Word → Word)
    (p : Profile) (a : Block p.l p.a.bits) (b : Block p.l p.b.bits)
    (c : BitVec p.c.bits) : BitVec p.d.bits :=
  narrow p.d.bits (step p (fun i => lane p.a.bits i a) (fun i => lane p.b.bits i b) (narrow 32 c))

def dpaUsing (step : Profile → (Nat → Word) → (Nat → Word) → Word → Word)
    (p : Profile) (stages : RTLGeometry.Stages)
    (a : Block p.shape.k p.a.bits) (b : Block p.shape.k p.b.bits)
    (c : BitVec p.c.bits) : BitVec p.d.bits :=
  narrow p.d.bits (chainUsing step p stages (fun i => lane p.a.bits i a) (fun i => lane p.b.bits i b) (narrow 32 c))

def mmaUsing (step : Profile → (Nat → Word) → (Nat → Word) → Word → Word)
    (p : Profile) (stages : RTLGeometry.Stages) (cells : RTLGeometry.Cells)
    (a : A p.shape p.a.bits) (b : B p.shape p.b.bits) (c : Tile p.shape p.c.bits) :
    Tile p.shape p.d.bits :=
  pack p.d.bits (p.shape.m * p.shape.n) (fun i =>
    let (r, s, d) := RTLGeometry.CellAt cells i
    chainUsing step p stages (fun k => lane p.a.bits (r*p.shape.k+k) a)
      (fun k => lane p.b.bits (k*p.shape.n+s) b) (lane p.c.bits d c))

abbrev dpaVia := dpaUsing fdpa
abbrev mmaVia := mmaUsing fdpa

end TensorCore.TFDPARTL

namespace TensorCore

theorem topBit_refines (x : Word) : TFDPARTL.topBit x = TFDPA.msb x := by
  unfold TFDPARTL.topBit TFDPA.msb
  simp only [Word] at *
  bv_decide

theorem quantize_refines (mag source target : Word) (rne : Bool) :
    TFDPARTL.quantize mag source target rne = TFDPA.quantize mag source target rne := by
  unfold TFDPARTL.quantize TFDPARTL.lowMask TFDPA.quantize TFDPA.ones
  simp only [Word] at *
  bv_decide

theorem finish_refines (p : Profile) (sumBits emax status : Word) :
    TFDPARTL.finish sumBits emax status p.d.eb p.d.fb p.resultFrac p.fraction p.rne =
      TFDPA.finish p sumBits emax status := by
  simp only [TFDPARTL.finish, TFDPARTL.encodeFinite, TFDPARTL.lowMask, TFDPARTL.maximum,
    topBit_refines, quantize_refines, TFDPA.finish, TFDPA.encodeFinite, TFDPA.ones, TFDPA.maxExp]

private theorem summary_folds (ts : List Term) (e f : Word) :
    ts.foldl (fun s t => (TFDPA.maxExp s.1 t.expo, s.2 ||| TFDPA.flags t)) (e, f) =
      (ts.foldl (fun e t => TFDPA.maxExp e t.expo) e,
       ts.foldl (fun f t => f ||| TFDPA.flags t) f) := by
  induction ts generalizing e f with
  | nil => rfl
  | cons t ts ih =>
    simp only [List.foldl_cons]
    exact ih _ _

private theorem decode_refines (f : Format) (x : Word) :
    TFDPARTL.decode x f.eb f.fb f.drop f.topFinite = TFDPA.decode f x := rfl

private theorem product_refines (p : Profile) (a b : Word) :
    TFDPARTL.productTerm (TFDPARTL.decode a p.a.eb p.a.fb p.a.drop p.a.topFinite)
      (TFDPARTL.decode b p.b.eb p.b.fb p.b.drop p.b.topFinite) (p.a.fb + p.b.fb) p.fraction p.zeroExp = TFDPA.product p a b := by
  rw [decode_refines p.a a, decode_refines p.b b]
  rfl

private theorem carry_refines (p : Profile) (c : Word) :
    TFDPARTL.carryTerm (TFDPARTL.decode c p.c.eb p.c.fb 0 false) p.c.fb p.fraction p.zeroExp = TFDPA.accumulator p c := by
  unfold TFDPA.accumulator
  rfl

private theorem max_refines (a b : Word) : TFDPARTL.maximum a b = TFDPA.maxExp a b := rfl
private theorem flags_refines (t : Term) : TFDPARTL.specialFlags t = TFDPA.flags t := rfl
private theorem align_refines (e : Word) (t : Term) : TFDPARTL.aligned t e = TFDPA.align e t := rfl

theorem fdpa_refines (p : Profile) (a b : Nat → Word) (c : Word) :
    TFDPARTL.fdpa p a b c = TFDPA.fdpa p a b c := by
  simp only [TFDPARTL.fdpa, TFDPA.fdpa, summary_folds, finish_refines,
    product_refines, carry_refines, max_refines, flags_refines, align_refines]

theorem tfdpa_port_refines (p : Profile) (a : Block p.l p.a.bits) (b : Block p.l p.b.bits)
    (c : BitVec p.c.bits) :
    TFDPARTL.fdpaPort p a b c = TFDPA.fdpaPort p a b c := by
  simp only [TFDPARTL.fdpaPort, TFDPA.fdpaPort, fdpa_refines]

private theorem chain_fold (p : Profile) (a b : Nat → Word) (j : Nat) (c : Word) :
    TFDPARTL.chain p a b j c =
      (List.range j).foldl (fun carry t =>
        TFDPA.fdpa p (fun i => a (t * p.l + i)) (fun i => b (t * p.l + i)) carry) c := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [List.range_succ, List.foldl_append]
    simp only [TFDPARTL.chain, List.foldl_cons, List.foldl_nil, fdpa_refines, ih]

theorem tfdpa_dpa_refines (p : Profile) (a : Block p.shape.k p.a.bits)
    (b : Block p.shape.k p.b.bits) (c : BitVec p.c.bits) :
    TFDPARTL.dpaPort p a b c = TFDPA.dpaPort p a b c := by
  simp only [TFDPARTL.dpaPort, TFDPA.dpaPort, TFDPA.dpa, chain_fold]

theorem tfdpa_mma_refines (p : Profile) (a : A p.shape p.a.bits) (b : B p.shape p.b.bits)
    (c : Tile p.shape p.c.bits) :
    TFDPARTL.mma p a b c = TFDPA.mma p a b c := by
  simp only [TFDPARTL.mma, TFDPARTL.cell, TFDPA.mma, TFDPA.element, TFDPA.dpa, chain_fold]

end TensorCore

namespace TensorCore

private theorem tfdpa_chainVia (p : Profile) (a b : Nat → Word) (n : Nat) (c : Word) :
    TFDPARTL.chainVia p (RTLGeometry.linearStages n p.l) a b c = TFDPARTL.chain p a b n c := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold TFDPARTL.chainVia TFDPARTL.chainUsing RTLGeometry.linearStages at *
    rw [List.range_succ, List.map_append, List.foldl_append]
    simp only [List.map_cons, List.map_nil, List.foldl_cons, List.foldl_nil, TFDPARTL.chain, ih]

theorem tfdpa_dpaVia_refines (p : Profile) (a : Block p.shape.k p.a.bits)
    (b : Block p.shape.k p.b.bits) (c : BitVec p.c.bits) :
    TFDPARTL.dpaVia p (RTLGeometry.linearStages p.groups p.l) a b c = TFDPA.dpaPort p a b c := by
  rw [← tfdpa_dpa_refines]
  simp only [TFDPARTL.dpaVia, TFDPARTL.dpaUsing, TFDPARTL.dpaPort, tfdpa_chainVia]

theorem tfdpa_mmaVia_refines (p : Profile) (a : A p.shape p.a.bits)
    (b : B p.shape p.b.bits) (c : Tile p.shape p.c.bits) :
    TFDPARTL.mmaVia p (RTLGeometry.linearStages p.groups p.l) (RTLGeometry.matrixCells p.shape) a b c =
      TFDPA.mma p a b c := by
  rw [← tfdpa_mma_refines]
  unfold TFDPARTL.mmaVia TFDPARTL.mmaUsing TFDPARTL.mma
  apply RTLGeometry.pack_congr
  intro i hi
  rw [RTLGeometry.cellAt_matrix _ _ hi]
  simp only [TFDPARTL.cell, tfdpa_chainVia, Nat.div_add_mod, Nat.mul_comm (i / p.shape.n) p.shape.n]

end TensorCore

namespace TensorCore.WideTFDPA
open WideMMA

/-- Unscaled products use unit scale factors. -/
def prepareWith (u : Arithmetic) (product : LaneProduct) (decodeScale : Word → Bool → Term64)
    (p : WideMMA.Profile) (a b : Nat → Word) (c : Word) (_alpha _beta : Nat → Word) : Prepared :=
  let unit := decodeScale 127 false
  withAccumulator u p c (laneProducts u product p unit unit a b)

abbrev prepare := prepareWith reference laneTerm scaleDecode
abbrev prepareRTL := prepareWith RTL.arithmetic RTL.laneTerm RTL.scaleDecode

theorem preparation_matches (p : WideMMA.Profile) : prepareRTL p = prepare p := by
  unfold prepareRTL prepare
  rw [RTL.arithmetic_matches, RTL.laneTerm_matches, RTL.scaleDecode_matches]

end TensorCore.WideTFDPA
