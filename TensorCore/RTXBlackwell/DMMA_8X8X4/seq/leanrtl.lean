import LeanRTL.Core.Semantics
import TensorCore.RTXBlackwell.DMMA_8X8X4.comb.leanrtl
import TensorCore.RTXBlackwell.DMMA_8X8X4.seq.spec

namespace TensorCore.RTXBlackwell.dmma_8x8x4.CycleRTL
set_option maxRecDepth 8192
namespace Raw

private def noInputs : _root_.LeanRTL.Env := fun _ => 0

def validNext (x0 : BitVec 1) (x1 : BitVec 1) : BitVec 1 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const x0) (.const (BitVec.ofNat 1 0))))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const x1) (.const (BitVec.ofNat 1 0))))) noInputs
  _root_.LeanRTL.eval (.const w1) noInputs

def outValid (x0 : BitVec 1) : BitVec 1 :=
  _root_.LeanRTL.eval (.const x0) noInputs

def outData (x0 : BitVec 1) (x1 : BitVec 4096) : BitVec 4096 :=
  let w0 : BitVec 4096 := _root_.LeanRTL.eval (.mux (.const x0) (.const x1) (.const (BitVec.ofNat 4096 0))) noInputs
  _root_.LeanRTL.eval (.const w0) noInputs

end Raw

def stages : TensorCore.RTLGeometry.Stages := [(0, 0), (1, 1), (2, 2), (3, 3)]
def cells : TensorCore.RTLGeometry.Cells := [
  (0, 0, 0), (0, 1, 1), (0, 2, 2), (0, 3, 3), (0, 4, 4), (0, 5, 5), (0, 6, 6), (0, 7, 7),
  (1, 0, 8), (1, 1, 9), (1, 2, 10), (1, 3, 11), (1, 4, 12), (1, 5, 13), (1, 6, 14), (1, 7, 15),
  (2, 0, 16), (2, 1, 17), (2, 2, 18), (2, 3, 19), (2, 4, 20), (2, 5, 21), (2, 6, 22), (2, 7, 23),
  (3, 0, 24), (3, 1, 25), (3, 2, 26), (3, 3, 27), (3, 4, 28), (3, 5, 29), (3, 6, 30), (3, 7, 31),
  (4, 0, 32), (4, 1, 33), (4, 2, 34), (4, 3, 35), (4, 4, 36), (4, 5, 37), (4, 6, 38), (4, 7, 39),
  (5, 0, 40), (5, 1, 41), (5, 2, 42), (5, 3, 43), (5, 4, 44), (5, 5, 45), (5, 6, 46), (5, 7, 47),
  (6, 0, 48), (6, 1, 49), (6, 2, 50), (6, 3, 51), (6, 4, 52), (6, 5, 53), (6, 6, 54), (6, 7, 55),
  (7, 0, 56), (7, 1, 57), (7, 2, 58), (7, 3, 59), (7, 4, 60), (7, 5, 61), (7, 6, 62), (7, 7, 63)
]
open TensorCore

structure Dot where
  a : Nat → Bits64
  b : Nat → Bits64
  c : Bits64

abbrev Packet := Nat → Dot
abbrev State := OrderedPipeline.State Packet

def capture (req : TransactionSpec.Request) : Packet :=
  let (a, b, c) := req
  fun i =>
    let (r, s, ci) := RTLGeometry.CellAt cells i
    ⟨ (fun k => getLane 64 (r * shape.k + k) a),
      (fun k => getLane 64 (k * shape.n + s) b),
      getLane 64 ci c ⟩

def advanceDot (j : Nat) (p : Dot) : Dot :=
  let ix := stages[j]?.getD (0, 0)
  { p with c := LeanRTL.Arithmetic.fma64 (p.a ix.1) (p.b ix.2) p.c }

def advance (j : Nat) (p : Packet) : Packet :=
  fun i => advanceDot j (p i)

def captureDot (req : CycleSpec.DotRequest) : Dot :=
  let (a, b, c) := req
  ⟨ (fun k => getLane 64 k a), (fun k => getLane 64 k b), c ⟩

def dotValue (p : Dot) : BitVec 64 := p.c

abbrev DotState := Nat → Dot
abbrev stepDot := OrderedPipeline.payloadStep captureDot advanceDot
def observeDot (s : DotState) : BitVec 64 := dotValue (s CycleSpec.latency)

def result (p : Packet) : TransactionSpec.Result :=
  pack 64 (shape.m * shape.n) (fun i => (p i).c)

def nextValid (rst valid : Bool) : Bool :=
  (Raw.validNext (BitVec.ofBool rst) (BitVec.ofBool valid)).getLsbD 0

def step (s : State) (i : CycleSpec.Input) : State :=
  { (OrderedPipeline.step capture advance s i) with
    valid := fun
      | 0 => nextValid i.rst i.in_valid
      | j + 1 => nextValid i.rst (s.valid j) }

def observe (s : State) : CycleSpec.Output :=
  let valid := BitVec.ofBool (s.valid CycleSpec.latency)
  ⟨(Raw.outValid valid).getLsbD 0, Raw.outData valid (result (s.payload CycleSpec.latency))⟩

abbrev trace := OrderedPipeline.trace step observe

end TensorCore.RTXBlackwell.dmma_8x8x4.CycleRTL
