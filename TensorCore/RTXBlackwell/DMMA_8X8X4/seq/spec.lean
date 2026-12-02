import TensorCore.RTXBlackwell.DMMA_8X8X4.comb.spec
import TensorCore.Basic.Pipeline

namespace TensorCore.RTXBlackwell.dmma_8x8x4
open TensorCore

namespace TransactionSpec

abbrev Request := A shape 64 × B shape 64 × Tile shape 64
abbrev Result := Tile shape 64

def execute (req : Request) : Result :=
  let (a, b, c) := req
  mmaSpec a b c

def trace (requests : List Request) : List Result :=
  requests.map execute

end TransactionSpec

namespace CycleSpec
open OrderedPipeline

abbrev Input := OrderedPipeline.Input TransactionSpec.Request
abbrev Output := OrderedPipeline.Output TransactionSpec.Result
abbrev State := SpecState TransactionSpec.Request

def latency : Nat := 4
abbrev DotRequest := Block 4 64 × Block 4 64 × BitVec 64

def dotResult (req : DotRequest) : BitVec 64 :=
  let (a, b, c) := req
  dpaSpec a b c

def empty : State := fun _ => none
def step (s : State) (i : Input) : State := specStep s i
def observe (s : State) : Output := specObserve latency 0 TransactionSpec.execute s
abbrev trace := OrderedPipeline.trace step observe
abbrev completedRequests := OrderedPipeline.completedRequests (X := TransactionSpec.Request) latency

theorem refines_transactions (inputs : List Input) :
    outputValues (trace empty inputs) = TransactionSpec.trace (completedRequests inputs) :=
  spec_refines_transactions inputs

end CycleSpec
end TensorCore.RTXBlackwell.dmma_8x8x4
