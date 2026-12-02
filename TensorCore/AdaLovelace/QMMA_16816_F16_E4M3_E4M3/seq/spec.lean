import TensorCore.AdaLovelace.QMMA_16816_F16_E4M3_E4M3.comb.spec
import TensorCore.Basic.Pipeline

namespace TensorCore.AdaLovelace.qmma_16816_f16_e4m3_e4m3
open TensorCore

namespace TransactionSpec

abbrev Request := A shape 8 × B shape 8 × Tile shape 16
abbrev Result := Tile shape 16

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

def latency : Nat := 3

def empty : State := fun _ => none
def step (s : State) (i : Input) : State := specStep s i
def observe (s : State) : Output := specObserve latency 0 TransactionSpec.execute s
abbrev trace := OrderedPipeline.trace step observe
abbrev completedRequests := OrderedPipeline.completedRequests (X := TransactionSpec.Request) latency

theorem refines_transactions (inputs : List Input) :
    outputValues (trace empty inputs) = TransactionSpec.trace (completedRequests inputs) :=
  spec_refines_transactions inputs

abbrev FDPARequest := BitVec 128 × BitVec 128 × BitVec 16

def completedFDPA : List FDPARequest → List (BitVec 16)
  | (a, b, c) :: j :: k :: rest => fdpaSpec a b c :: completedFDPA (j :: k :: rest)
  | _ => []

end CycleSpec
end TensorCore.AdaLovelace.qmma_16816_f16_e4m3_e4m3
