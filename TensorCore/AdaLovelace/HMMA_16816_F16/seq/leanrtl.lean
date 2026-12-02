import LeanRTL.Core.Semantics
import TensorCore.Arithmetic.T_FDPA
import TensorCore.AdaLovelace.HMMA_16816_F16.seq.spec

namespace TensorCore.AdaLovelace.hmma_16816_f16.CycleRTL
set_option maxRecDepth 8192
namespace Raw

private def noInputs : _root_.LeanRTL.Env := fun _ => 0

def carry (x0 : BitVec 16) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w2) (.const (BitVec.ofNat 1 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0)))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w6 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w4) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w7 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w1) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 0 10 (.const x0)))) noInputs
  let w8 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w6) (.const (BitVec.ofNat 32 256))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w7) (.const (BitVec.ofNat 32 0))))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w11 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w8) (.const (BitVec.ofNat 32 15))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (.const (BitVec.ofNat 32 236)) (.const w11)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 18 49 (.slice 0 18 (.const w7)) (@_root_.LeanRTL.Expr.concat 14 35 (.const (BitVec.ofNat 14 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w12) (@_root_.LeanRTL.Expr.concat 1 2 (.slice 15 1 (.const x0)) (@_root_.LeanRTL.Expr.concat 1 1 (.const w10) (.const w3)))))) noInputs

def product0 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 15 1 (.const x0)) (.slice 15 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 0 10 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 0 10 (.const x1)))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w14) (.const (BitVec.ofNat 32 256))) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w15) (.const (BitVec.ofNat 32 256))) noInputs
  let w20 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w17) (.const (BitVec.ofNat 32 0))))) noInputs
  let w21 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w16) (.const (BitVec.ofNat 32 0))))) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0))))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0))))) noInputs
  let w24 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w20) (.const (BitVec.ofNat 1 0))))) noInputs
  let w25 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w21) (.const (BitVec.ofNat 1 0))))) noInputs
  let w26 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w22) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0))))) noInputs
  let w27 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w26) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w24) (.const (BitVec.ofNat 1 0))))) noInputs
  let w28 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w27) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w25) (.const (BitVec.ofNat 1 0))))) noInputs
  let w29 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w16) (.const w17)) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w18) (.const (BitVec.ofNat 32 15))) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w19) (.const (BitVec.ofNat 32 15))) noInputs
  let w32 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w30) (.const w31)) noInputs
  let w33 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w29) (.const (BitVec.ofNat 32 0))))) noInputs
  let w34 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w32) (.const (BitVec.ofNat 32 256))) noInputs
  let w35 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w33) (.const (BitVec.ofNat 32 236)) (.const w34)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 28 39 (.slice 0 28 (.const w29)) (@_root_.LeanRTL.Expr.concat 4 35 (.const (BitVec.ofNat 4 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product1 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 16 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 16 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 16 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 16 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 31 1 (.const x0)) (.slice 31 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 16 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 16 10 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 16 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 16 10 (.const x1)))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w14) (.const (BitVec.ofNat 32 256))) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w15) (.const (BitVec.ofNat 32 256))) noInputs
  let w20 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w17) (.const (BitVec.ofNat 32 0))))) noInputs
  let w21 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w16) (.const (BitVec.ofNat 32 0))))) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0))))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0))))) noInputs
  let w24 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w20) (.const (BitVec.ofNat 1 0))))) noInputs
  let w25 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w21) (.const (BitVec.ofNat 1 0))))) noInputs
  let w26 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w22) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0))))) noInputs
  let w27 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w26) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w24) (.const (BitVec.ofNat 1 0))))) noInputs
  let w28 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w27) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w25) (.const (BitVec.ofNat 1 0))))) noInputs
  let w29 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w16) (.const w17)) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w18) (.const (BitVec.ofNat 32 15))) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w19) (.const (BitVec.ofNat 32 15))) noInputs
  let w32 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w30) (.const w31)) noInputs
  let w33 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w29) (.const (BitVec.ofNat 32 0))))) noInputs
  let w34 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w32) (.const (BitVec.ofNat 32 256))) noInputs
  let w35 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w33) (.const (BitVec.ofNat 32 236)) (.const w34)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 28 39 (.slice 0 28 (.const w29)) (@_root_.LeanRTL.Expr.concat 4 35 (.const (BitVec.ofNat 4 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product2 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 32 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 32 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 32 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 32 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 47 1 (.const x0)) (.slice 47 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 32 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 32 10 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 32 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 32 10 (.const x1)))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w14) (.const (BitVec.ofNat 32 256))) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w15) (.const (BitVec.ofNat 32 256))) noInputs
  let w20 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w17) (.const (BitVec.ofNat 32 0))))) noInputs
  let w21 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w16) (.const (BitVec.ofNat 32 0))))) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0))))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0))))) noInputs
  let w24 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w20) (.const (BitVec.ofNat 1 0))))) noInputs
  let w25 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w21) (.const (BitVec.ofNat 1 0))))) noInputs
  let w26 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w22) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0))))) noInputs
  let w27 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w26) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w24) (.const (BitVec.ofNat 1 0))))) noInputs
  let w28 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w27) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w25) (.const (BitVec.ofNat 1 0))))) noInputs
  let w29 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w16) (.const w17)) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w18) (.const (BitVec.ofNat 32 15))) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w19) (.const (BitVec.ofNat 32 15))) noInputs
  let w32 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w30) (.const w31)) noInputs
  let w33 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w29) (.const (BitVec.ofNat 32 0))))) noInputs
  let w34 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w32) (.const (BitVec.ofNat 32 256))) noInputs
  let w35 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w33) (.const (BitVec.ofNat 32 236)) (.const w34)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 28 39 (.slice 0 28 (.const w29)) (@_root_.LeanRTL.Expr.concat 4 35 (.const (BitVec.ofNat 4 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product3 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 48 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 48 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 48 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 48 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 63 1 (.const x0)) (.slice 63 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 48 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 48 10 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 48 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 48 10 (.const x1)))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w14) (.const (BitVec.ofNat 32 256))) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w15) (.const (BitVec.ofNat 32 256))) noInputs
  let w20 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w17) (.const (BitVec.ofNat 32 0))))) noInputs
  let w21 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w16) (.const (BitVec.ofNat 32 0))))) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0))))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0))))) noInputs
  let w24 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w20) (.const (BitVec.ofNat 1 0))))) noInputs
  let w25 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w21) (.const (BitVec.ofNat 1 0))))) noInputs
  let w26 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w22) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0))))) noInputs
  let w27 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w26) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w24) (.const (BitVec.ofNat 1 0))))) noInputs
  let w28 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w27) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w25) (.const (BitVec.ofNat 1 0))))) noInputs
  let w29 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w16) (.const w17)) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w18) (.const (BitVec.ofNat 32 15))) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w19) (.const (BitVec.ofNat 32 15))) noInputs
  let w32 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w30) (.const w31)) noInputs
  let w33 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w29) (.const (BitVec.ofNat 32 0))))) noInputs
  let w34 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w32) (.const (BitVec.ofNat 32 256))) noInputs
  let w35 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w33) (.const (BitVec.ofNat 32 236)) (.const w34)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 28 39 (.slice 0 28 (.const w29)) (@_root_.LeanRTL.Expr.concat 4 35 (.const (BitVec.ofNat 4 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product4 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 64 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 64 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 64 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 64 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 79 1 (.const x0)) (.slice 79 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 64 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 64 10 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 64 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 64 10 (.const x1)))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w14) (.const (BitVec.ofNat 32 256))) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w15) (.const (BitVec.ofNat 32 256))) noInputs
  let w20 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w17) (.const (BitVec.ofNat 32 0))))) noInputs
  let w21 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w16) (.const (BitVec.ofNat 32 0))))) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0))))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0))))) noInputs
  let w24 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w20) (.const (BitVec.ofNat 1 0))))) noInputs
  let w25 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w21) (.const (BitVec.ofNat 1 0))))) noInputs
  let w26 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w22) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0))))) noInputs
  let w27 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w26) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w24) (.const (BitVec.ofNat 1 0))))) noInputs
  let w28 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w27) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w25) (.const (BitVec.ofNat 1 0))))) noInputs
  let w29 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w16) (.const w17)) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w18) (.const (BitVec.ofNat 32 15))) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w19) (.const (BitVec.ofNat 32 15))) noInputs
  let w32 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w30) (.const w31)) noInputs
  let w33 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w29) (.const (BitVec.ofNat 32 0))))) noInputs
  let w34 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w32) (.const (BitVec.ofNat 32 256))) noInputs
  let w35 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w33) (.const (BitVec.ofNat 32 236)) (.const w34)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 28 39 (.slice 0 28 (.const w29)) (@_root_.LeanRTL.Expr.concat 4 35 (.const (BitVec.ofNat 4 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product5 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 80 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 80 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 80 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 80 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 95 1 (.const x0)) (.slice 95 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 80 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 80 10 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 80 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 80 10 (.const x1)))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w14) (.const (BitVec.ofNat 32 256))) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w15) (.const (BitVec.ofNat 32 256))) noInputs
  let w20 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w17) (.const (BitVec.ofNat 32 0))))) noInputs
  let w21 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w16) (.const (BitVec.ofNat 32 0))))) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0))))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0))))) noInputs
  let w24 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w20) (.const (BitVec.ofNat 1 0))))) noInputs
  let w25 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w21) (.const (BitVec.ofNat 1 0))))) noInputs
  let w26 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w22) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0))))) noInputs
  let w27 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w26) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w24) (.const (BitVec.ofNat 1 0))))) noInputs
  let w28 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w27) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w25) (.const (BitVec.ofNat 1 0))))) noInputs
  let w29 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w16) (.const w17)) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w18) (.const (BitVec.ofNat 32 15))) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w19) (.const (BitVec.ofNat 32 15))) noInputs
  let w32 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w30) (.const w31)) noInputs
  let w33 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w29) (.const (BitVec.ofNat 32 0))))) noInputs
  let w34 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w32) (.const (BitVec.ofNat 32 256))) noInputs
  let w35 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w33) (.const (BitVec.ofNat 32 236)) (.const w34)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 28 39 (.slice 0 28 (.const w29)) (@_root_.LeanRTL.Expr.concat 4 35 (.const (BitVec.ofNat 4 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product6 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 96 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 96 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 96 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 96 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 111 1 (.const x0)) (.slice 111 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 96 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 96 10 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 96 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 96 10 (.const x1)))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w14) (.const (BitVec.ofNat 32 256))) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w15) (.const (BitVec.ofNat 32 256))) noInputs
  let w20 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w17) (.const (BitVec.ofNat 32 0))))) noInputs
  let w21 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w16) (.const (BitVec.ofNat 32 0))))) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0))))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0))))) noInputs
  let w24 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w20) (.const (BitVec.ofNat 1 0))))) noInputs
  let w25 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w21) (.const (BitVec.ofNat 1 0))))) noInputs
  let w26 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w22) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0))))) noInputs
  let w27 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w26) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w24) (.const (BitVec.ofNat 1 0))))) noInputs
  let w28 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w27) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w25) (.const (BitVec.ofNat 1 0))))) noInputs
  let w29 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w16) (.const w17)) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w18) (.const (BitVec.ofNat 32 15))) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w19) (.const (BitVec.ofNat 32 15))) noInputs
  let w32 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w30) (.const w31)) noInputs
  let w33 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w29) (.const (BitVec.ofNat 32 0))))) noInputs
  let w34 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w32) (.const (BitVec.ofNat 32 256))) noInputs
  let w35 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w33) (.const (BitVec.ofNat 32 236)) (.const w34)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 28 39 (.slice 0 28 (.const w29)) (@_root_.LeanRTL.Expr.concat 4 35 (.const (BitVec.ofNat 4 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product7 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 112 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 112 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 112 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 112 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 127 1 (.const x0)) (.slice 127 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 112 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 112 10 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 112 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 112 10 (.const x1)))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w14) (.const (BitVec.ofNat 32 256))) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w15) (.const (BitVec.ofNat 32 256))) noInputs
  let w20 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w17) (.const (BitVec.ofNat 32 0))))) noInputs
  let w21 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w16) (.const (BitVec.ofNat 32 0))))) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0))))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0))))) noInputs
  let w24 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w20) (.const (BitVec.ofNat 1 0))))) noInputs
  let w25 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w21) (.const (BitVec.ofNat 1 0))))) noInputs
  let w26 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w22) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0))))) noInputs
  let w27 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w26) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w24) (.const (BitVec.ofNat 1 0))))) noInputs
  let w28 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w27) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w25) (.const (BitVec.ofNat 1 0))))) noInputs
  let w29 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w16) (.const w17)) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w18) (.const (BitVec.ofNat 32 15))) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w19) (.const (BitVec.ofNat 32 15))) noInputs
  let w32 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w30) (.const w31)) noInputs
  let w33 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w29) (.const (BitVec.ofNat 32 0))))) noInputs
  let w34 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w32) (.const (BitVec.ofNat 32 256))) noInputs
  let w35 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w33) (.const (BitVec.ofNat 32 236)) (.const w34)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 28 39 (.slice 0 28 (.const w29)) (@_root_.LeanRTL.Expr.concat 4 35 (.const (BitVec.ofNat 4 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def summary (x0 : BitVec 128) (x1 : BitVec 128) (x2 : BitVec 16) : BitVec 32 × BitVec 32 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x2))) (.const (BitVec.ofNat 32 31))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w14 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w15 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w16 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w17 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w18 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w19 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w20 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w21 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x2))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w24 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w25 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w26 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w27 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w28 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w29 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w30 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w31 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w32 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w33 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w34 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 96 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w35 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 96 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w36 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 112 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w37 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 112 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w38 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x2))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w39 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w40 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w41 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 16 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w42 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 16 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w43 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 32 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w44 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 32 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w45 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 48 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w46 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 48 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w47 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 64 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w48 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 64 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w49 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 80 10 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w50 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 80 10 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w51 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w34) (.const (BitVec.ofNat 1 0))))) noInputs
  let w52 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w35) (.const (BitVec.ofNat 1 0))))) noInputs
  let w53 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w2) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w36) (.const (BitVec.ofNat 1 0))))) noInputs
  let w54 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w3) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w37) (.const (BitVec.ofNat 1 0))))) noInputs
  let w55 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w38) (.const (BitVec.ofNat 1 0))))) noInputs
  let w56 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w39) (.const (BitVec.ofNat 1 0))))) noInputs
  let w57 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w40) (.const (BitVec.ofNat 1 0))))) noInputs
  let w58 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w41) (.const (BitVec.ofNat 1 0))))) noInputs
  let w59 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w8) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w42) (.const (BitVec.ofNat 1 0))))) noInputs
  let w60 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w9) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w43) (.const (BitVec.ofNat 1 0))))) noInputs
  let w61 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w10) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w44) (.const (BitVec.ofNat 1 0))))) noInputs
  let w62 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w45) (.const (BitVec.ofNat 1 0))))) noInputs
  let w63 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w46) (.const (BitVec.ofNat 1 0))))) noInputs
  let w64 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w13) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w47) (.const (BitVec.ofNat 1 0))))) noInputs
  let w65 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w14) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w48) (.const (BitVec.ofNat 1 0))))) noInputs
  let w66 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w15) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w49) (.const (BitVec.ofNat 1 0))))) noInputs
  let w67 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w16) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w50) (.const (BitVec.ofNat 1 0))))) noInputs
  let w68 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w51) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w52) (.const (BitVec.ofNat 1 0))))) noInputs
  let w69 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w53) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w54) (.const (BitVec.ofNat 1 0))))) noInputs
  let w70 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w56) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w57) (.const (BitVec.ofNat 1 0))))) noInputs
  let w71 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w58) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w59) (.const (BitVec.ofNat 1 0))))) noInputs
  let w72 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w60) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w61) (.const (BitVec.ofNat 1 0))))) noInputs
  let w73 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w62) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w63) (.const (BitVec.ofNat 1 0))))) noInputs
  let w74 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w64) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w65) (.const (BitVec.ofNat 1 0))))) noInputs
  let w75 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w66) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w67) (.const (BitVec.ofNat 1 0))))) noInputs
  let w76 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0)))) noInputs
  let w77 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1)))) noInputs
  let w78 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0)))) noInputs
  let w79 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1)))) noInputs
  let w80 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x2)))) noInputs
  let w81 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0)))) noInputs
  let w82 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1)))) noInputs
  let w83 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0)))) noInputs
  let w84 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1)))) noInputs
  let w85 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0)))) noInputs
  let w86 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1)))) noInputs
  let w87 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0)))) noInputs
  let w88 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1)))) noInputs
  let w89 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0)))) noInputs
  let w90 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1)))) noInputs
  let w91 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0)))) noInputs
  let w92 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1)))) noInputs
  let w93 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 96 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w94 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 96 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w95 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 112 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w96 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 112 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w97 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x2))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w98 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w99 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w100 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 16 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w101 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 16 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w102 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 32 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w103 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 32 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w104 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 48 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w105 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 48 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w106 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 64 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w107 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 64 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w108 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 80 10 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w109 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 80 10 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w110 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 111 1 (.const x0)) (.slice 111 1 (.const x1)))) noInputs
  let w111 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 127 1 (.const x0)) (.slice 127 1 (.const x1)))) noInputs
  let w112 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 15 1 (.const x0)) (.slice 15 1 (.const x1)))) noInputs
  let w113 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 31 1 (.const x0)) (.slice 31 1 (.const x1)))) noInputs
  let w114 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 47 1 (.const x0)) (.slice 47 1 (.const x1)))) noInputs
  let w115 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 63 1 (.const x0)) (.slice 63 1 (.const x1)))) noInputs
  let w116 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 79 1 (.const x0)) (.slice 79 1 (.const x1)))) noInputs
  let w117 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 95 1 (.const x0)) (.slice 95 1 (.const x1)))) noInputs
  let w118 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w76) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w119 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w77) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w120 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w78) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w121 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w79) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w122 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w80) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x2))) (.const (BitVec.ofNat 32 1))) noInputs
  let w123 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w81) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w124 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w82) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w125 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w83) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w126 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w84) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w127 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w85) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w128 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w86) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w129 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w87) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w130 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w88) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w131 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w89) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w132 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w90) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w133 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w91) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w134 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w92) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w135 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w17) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 96 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 96 10 (.const x0)))) noInputs
  let w136 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w18) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 96 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 96 10 (.const x1)))) noInputs
  let w137 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w19) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 112 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 112 10 (.const x0)))) noInputs
  let w138 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w20) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 112 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 112 10 (.const x1)))) noInputs
  let w139 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w21) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x2))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 0 10 (.const x2)))) noInputs
  let w140 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 0 10 (.const x0)))) noInputs
  let w141 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w23) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 0 10 (.const x1)))) noInputs
  let w142 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w24) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 16 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 16 10 (.const x0)))) noInputs
  let w143 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w25) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 16 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 16 10 (.const x1)))) noInputs
  let w144 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w26) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 32 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 32 10 (.const x0)))) noInputs
  let w145 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w27) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 32 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 32 10 (.const x1)))) noInputs
  let w146 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w28) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 48 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 48 10 (.const x0)))) noInputs
  let w147 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w29) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 48 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 48 10 (.const x1)))) noInputs
  let w148 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w30) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 64 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 64 10 (.const x0)))) noInputs
  let w149 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w31) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 64 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 64 10 (.const x1)))) noInputs
  let w150 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w32) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 80 10 (.const x0))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 80 10 (.const x0)))) noInputs
  let w151 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w33) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 80 10 (.const x1))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 80 10 (.const x1)))) noInputs
  let w152 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w110) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w153 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w68) (.const w152) (.const (BitVec.ofNat 32 0))) noInputs
  let w154 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w111) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w155 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w69) (.const w154) (.const (BitVec.ofNat 32 0))) noInputs
  let w156 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 15 1 (.const x2)) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w157 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w55) (.const w156) (.const (BitVec.ofNat 32 0))) noInputs
  let w158 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w112) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w159 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w70) (.const w158) (.const (BitVec.ofNat 32 0))) noInputs
  let w160 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w113) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w161 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w71) (.const w160) (.const (BitVec.ofNat 32 0))) noInputs
  let w162 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w114) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w163 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w72) (.const w162) (.const (BitVec.ofNat 32 0))) noInputs
  let w164 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w115) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w165 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w73) (.const w164) (.const (BitVec.ofNat 32 0))) noInputs
  let w166 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w116) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w167 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w74) (.const w166) (.const (BitVec.ofNat 32 0))) noInputs
  let w168 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w117) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w169 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w75) (.const w168) (.const (BitVec.ofNat 32 0))) noInputs
  let w170 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w118) (.const (BitVec.ofNat 32 256))) noInputs
  let w171 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w119) (.const (BitVec.ofNat 32 256))) noInputs
  let w172 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w120) (.const (BitVec.ofNat 32 256))) noInputs
  let w173 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w121) (.const (BitVec.ofNat 32 256))) noInputs
  let w174 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w122) (.const (BitVec.ofNat 32 256))) noInputs
  let w175 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w123) (.const (BitVec.ofNat 32 256))) noInputs
  let w176 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w124) (.const (BitVec.ofNat 32 256))) noInputs
  let w177 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w125) (.const (BitVec.ofNat 32 256))) noInputs
  let w178 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w126) (.const (BitVec.ofNat 32 256))) noInputs
  let w179 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w127) (.const (BitVec.ofNat 32 256))) noInputs
  let w180 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w128) (.const (BitVec.ofNat 32 256))) noInputs
  let w181 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w129) (.const (BitVec.ofNat 32 256))) noInputs
  let w182 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w130) (.const (BitVec.ofNat 32 256))) noInputs
  let w183 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w131) (.const (BitVec.ofNat 32 256))) noInputs
  let w184 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w132) (.const (BitVec.ofNat 32 256))) noInputs
  let w185 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w133) (.const (BitVec.ofNat 32 256))) noInputs
  let w186 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w134) (.const (BitVec.ofNat 32 256))) noInputs
  let w187 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w139) (.const (BitVec.ofNat 32 0))))) noInputs
  let w188 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w136) (.const (BitVec.ofNat 32 0))))) noInputs
  let w189 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w135) (.const (BitVec.ofNat 32 0))))) noInputs
  let w190 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w138) (.const (BitVec.ofNat 32 0))))) noInputs
  let w191 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w137) (.const (BitVec.ofNat 32 0))))) noInputs
  let w192 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w141) (.const (BitVec.ofNat 32 0))))) noInputs
  let w193 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w140) (.const (BitVec.ofNat 32 0))))) noInputs
  let w194 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w143) (.const (BitVec.ofNat 32 0))))) noInputs
  let w195 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w142) (.const (BitVec.ofNat 32 0))))) noInputs
  let w196 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w145) (.const (BitVec.ofNat 32 0))))) noInputs
  let w197 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w144) (.const (BitVec.ofNat 32 0))))) noInputs
  let w198 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w147) (.const (BitVec.ofNat 32 0))))) noInputs
  let w199 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w146) (.const (BitVec.ofNat 32 0))))) noInputs
  let w200 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w149) (.const (BitVec.ofNat 32 0))))) noInputs
  let w201 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w148) (.const (BitVec.ofNat 32 0))))) noInputs
  let w202 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w151) (.const (BitVec.ofNat 32 0))))) noInputs
  let w203 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w150) (.const (BitVec.ofNat 32 0))))) noInputs
  let w204 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w93) (.const (BitVec.ofNat 1 0))))) noInputs
  let w205 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w94) (.const (BitVec.ofNat 1 0))))) noInputs
  let w206 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w2) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w95) (.const (BitVec.ofNat 1 0))))) noInputs
  let w207 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w3) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w96) (.const (BitVec.ofNat 1 0))))) noInputs
  let w208 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w97) (.const (BitVec.ofNat 1 0))))) noInputs
  let w209 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w98) (.const (BitVec.ofNat 1 0))))) noInputs
  let w210 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w99) (.const (BitVec.ofNat 1 0))))) noInputs
  let w211 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w100) (.const (BitVec.ofNat 1 0))))) noInputs
  let w212 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w8) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w101) (.const (BitVec.ofNat 1 0))))) noInputs
  let w213 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w9) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w102) (.const (BitVec.ofNat 1 0))))) noInputs
  let w214 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w10) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w103) (.const (BitVec.ofNat 1 0))))) noInputs
  let w215 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w104) (.const (BitVec.ofNat 1 0))))) noInputs
  let w216 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w105) (.const (BitVec.ofNat 1 0))))) noInputs
  let w217 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w13) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w106) (.const (BitVec.ofNat 1 0))))) noInputs
  let w218 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w14) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w107) (.const (BitVec.ofNat 1 0))))) noInputs
  let w219 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w15) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w108) (.const (BitVec.ofNat 1 0))))) noInputs
  let w220 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w16) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w109) (.const (BitVec.ofNat 1 0))))) noInputs
  let w221 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w51) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w188) (.const (BitVec.ofNat 1 0))))) noInputs
  let w222 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w52) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w189) (.const (BitVec.ofNat 1 0))))) noInputs
  let w223 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w53) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w190) (.const (BitVec.ofNat 1 0))))) noInputs
  let w224 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w54) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w191) (.const (BitVec.ofNat 1 0))))) noInputs
  let w225 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w56) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w192) (.const (BitVec.ofNat 1 0))))) noInputs
  let w226 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w57) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w193) (.const (BitVec.ofNat 1 0))))) noInputs
  let w227 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w58) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w194) (.const (BitVec.ofNat 1 0))))) noInputs
  let w228 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w59) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w195) (.const (BitVec.ofNat 1 0))))) noInputs
  let w229 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w60) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w196) (.const (BitVec.ofNat 1 0))))) noInputs
  let w230 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w61) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w197) (.const (BitVec.ofNat 1 0))))) noInputs
  let w231 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w62) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w198) (.const (BitVec.ofNat 1 0))))) noInputs
  let w232 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w63) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w199) (.const (BitVec.ofNat 1 0))))) noInputs
  let w233 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w64) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w200) (.const (BitVec.ofNat 1 0))))) noInputs
  let w234 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w65) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w201) (.const (BitVec.ofNat 1 0))))) noInputs
  let w235 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w66) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w202) (.const (BitVec.ofNat 1 0))))) noInputs
  let w236 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w67) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w203) (.const (BitVec.ofNat 1 0))))) noInputs
  let w237 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w204) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w205) (.const (BitVec.ofNat 1 0))))) noInputs
  let w238 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w237) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w221) (.const (BitVec.ofNat 1 0))))) noInputs
  let w239 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w238) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w222) (.const (BitVec.ofNat 1 0))))) noInputs
  let w240 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w206) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w207) (.const (BitVec.ofNat 1 0))))) noInputs
  let w241 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w240) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w223) (.const (BitVec.ofNat 1 0))))) noInputs
  let w242 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w241) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w224) (.const (BitVec.ofNat 1 0))))) noInputs
  let w243 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w209) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w210) (.const (BitVec.ofNat 1 0))))) noInputs
  let w244 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w243) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w225) (.const (BitVec.ofNat 1 0))))) noInputs
  let w245 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w244) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w226) (.const (BitVec.ofNat 1 0))))) noInputs
  let w246 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w211) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w212) (.const (BitVec.ofNat 1 0))))) noInputs
  let w247 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w246) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w227) (.const (BitVec.ofNat 1 0))))) noInputs
  let w248 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w247) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w228) (.const (BitVec.ofNat 1 0))))) noInputs
  let w249 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w213) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w214) (.const (BitVec.ofNat 1 0))))) noInputs
  let w250 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w249) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w229) (.const (BitVec.ofNat 1 0))))) noInputs
  let w251 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w250) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w230) (.const (BitVec.ofNat 1 0))))) noInputs
  let w252 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w215) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w216) (.const (BitVec.ofNat 1 0))))) noInputs
  let w253 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w252) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w231) (.const (BitVec.ofNat 1 0))))) noInputs
  let w254 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w253) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w232) (.const (BitVec.ofNat 1 0))))) noInputs
  let w255 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w217) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w218) (.const (BitVec.ofNat 1 0))))) noInputs
  let w256 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w255) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w233) (.const (BitVec.ofNat 1 0))))) noInputs
  let w257 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w256) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w234) (.const (BitVec.ofNat 1 0))))) noInputs
  let w258 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w219) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w220) (.const (BitVec.ofNat 1 0))))) noInputs
  let w259 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w258) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w235) (.const (BitVec.ofNat 1 0))))) noInputs
  let w260 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w259) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w236) (.const (BitVec.ofNat 1 0))))) noInputs
  let w261 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w135) (.const w136)) noInputs
  let w262 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w137) (.const w138)) noInputs
  let w263 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w140) (.const w141)) noInputs
  let w264 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w142) (.const w143)) noInputs
  let w265 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w144) (.const w145)) noInputs
  let w266 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w146) (.const w147)) noInputs
  let w267 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w148) (.const w149)) noInputs
  let w268 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w150) (.const w151)) noInputs
  let w269 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w170) (.const (BitVec.ofNat 32 15))) noInputs
  let w270 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w171) (.const (BitVec.ofNat 32 15))) noInputs
  let w271 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w172) (.const (BitVec.ofNat 32 15))) noInputs
  let w272 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w173) (.const (BitVec.ofNat 32 15))) noInputs
  let w273 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w174) (.const (BitVec.ofNat 32 15))) noInputs
  let w274 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w175) (.const (BitVec.ofNat 32 15))) noInputs
  let w275 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w176) (.const (BitVec.ofNat 32 15))) noInputs
  let w276 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w177) (.const (BitVec.ofNat 32 15))) noInputs
  let w277 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w178) (.const (BitVec.ofNat 32 15))) noInputs
  let w278 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w179) (.const (BitVec.ofNat 32 15))) noInputs
  let w279 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w180) (.const (BitVec.ofNat 32 15))) noInputs
  let w280 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w181) (.const (BitVec.ofNat 32 15))) noInputs
  let w281 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w182) (.const (BitVec.ofNat 32 15))) noInputs
  let w282 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w183) (.const (BitVec.ofNat 32 15))) noInputs
  let w283 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w184) (.const (BitVec.ofNat 32 15))) noInputs
  let w284 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w185) (.const (BitVec.ofNat 32 15))) noInputs
  let w285 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w186) (.const (BitVec.ofNat 32 15))) noInputs
  let w286 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w187) (.const (BitVec.ofNat 32 236)) (.const w273)) noInputs
  let w287 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w239) (.const (BitVec.ofNat 32 1)) (.const w153)) noInputs
  let w288 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w242) (.const (BitVec.ofNat 32 1)) (.const w155)) noInputs
  let w289 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w208) (.const (BitVec.ofNat 32 1)) (.const w157)) noInputs
  let w290 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w245) (.const (BitVec.ofNat 32 1)) (.const w159)) noInputs
  let w291 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w248) (.const (BitVec.ofNat 32 1)) (.const w161)) noInputs
  let w292 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w251) (.const (BitVec.ofNat 32 1)) (.const w163)) noInputs
  let w293 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w254) (.const (BitVec.ofNat 32 1)) (.const w165)) noInputs
  let w294 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w257) (.const (BitVec.ofNat 32 1)) (.const w167)) noInputs
  let w295 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w260) (.const (BitVec.ofNat 32 1)) (.const w169)) noInputs
  let w296 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w269) (.const w270)) noInputs
  let w297 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w271) (.const w272)) noInputs
  let w298 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w274) (.const w275)) noInputs
  let w299 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w276) (.const w277)) noInputs
  let w300 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w278) (.const w279)) noInputs
  let w301 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w280) (.const w281)) noInputs
  let w302 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w282) (.const w283)) noInputs
  let w303 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w284) (.const w285)) noInputs
  let w304 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w261) (.const (BitVec.ofNat 32 0))))) noInputs
  let w305 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w262) (.const (BitVec.ofNat 32 0))))) noInputs
  let w306 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w263) (.const (BitVec.ofNat 32 0))))) noInputs
  let w307 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w264) (.const (BitVec.ofNat 32 0))))) noInputs
  let w308 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w265) (.const (BitVec.ofNat 32 0))))) noInputs
  let w309 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w266) (.const (BitVec.ofNat 32 0))))) noInputs
  let w310 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w267) (.const (BitVec.ofNat 32 0))))) noInputs
  let w311 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w268) (.const (BitVec.ofNat 32 0))))) noInputs
  let w312 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w289) (.const w290)) noInputs
  let w313 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w312) (.const w291)) noInputs
  let w314 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w313) (.const w292)) noInputs
  let w315 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w314) (.const w293)) noInputs
  let w316 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w315) (.const w294)) noInputs
  let w317 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w316) (.const w295)) noInputs
  let w318 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w317) (.const w287)) noInputs
  let w319 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w318) (.const w288)) noInputs
  let w320 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w296) (.const (BitVec.ofNat 32 256))) noInputs
  let w321 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w297) (.const (BitVec.ofNat 32 256))) noInputs
  let w322 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w298) (.const (BitVec.ofNat 32 256))) noInputs
  let w323 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w299) (.const (BitVec.ofNat 32 256))) noInputs
  let w324 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w300) (.const (BitVec.ofNat 32 256))) noInputs
  let w325 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w301) (.const (BitVec.ofNat 32 256))) noInputs
  let w326 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w302) (.const (BitVec.ofNat 32 256))) noInputs
  let w327 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w303) (.const (BitVec.ofNat 32 256))) noInputs
  let w328 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w304) (.const (BitVec.ofNat 32 236)) (.const w320)) noInputs
  let w329 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w305) (.const (BitVec.ofNat 32 236)) (.const w321)) noInputs
  let w330 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w306) (.const (BitVec.ofNat 32 236)) (.const w322)) noInputs
  let w331 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w307) (.const (BitVec.ofNat 32 236)) (.const w323)) noInputs
  let w332 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w308) (.const (BitVec.ofNat 32 236)) (.const w324)) noInputs
  let w333 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w309) (.const (BitVec.ofNat 32 236)) (.const w325)) noInputs
  let w334 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w310) (.const (BitVec.ofNat 32 236)) (.const w326)) noInputs
  let w335 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w311) (.const (BitVec.ofNat 32 236)) (.const w327)) noInputs
  let w336 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w286) (.const w330)) noInputs
  let w337 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w336) (.const w330) (.const w286)) noInputs
  let w338 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w337) (.const w331)) noInputs
  let w339 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w338) (.const w331) (.const w337)) noInputs
  let w340 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w339) (.const w332)) noInputs
  let w341 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w340) (.const w332) (.const w339)) noInputs
  let w342 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w341) (.const w333)) noInputs
  let w343 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w342) (.const w333) (.const w341)) noInputs
  let w344 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w343) (.const w334)) noInputs
  let w345 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w344) (.const w334) (.const w343)) noInputs
  let w346 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w345) (.const w335)) noInputs
  let w347 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w346) (.const w335) (.const w345)) noInputs
  let w348 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w347) (.const w328)) noInputs
  let w349 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w348) (.const w328) (.const w347)) noInputs
  let w350 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w349) (.const w329)) noInputs
  let w351 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w350) (.const w329) (.const w349)) noInputs
  ⟨_root_.LeanRTL.eval (.const w351) noInputs, _root_.LeanRTL.eval (.const w319) noInputs⟩

def sum (x0 : BitVec 67) (x1 : BitVec 67) (x2 : BitVec 67) (x3 : BitVec 67) (x4 : BitVec 67) (x5 : BitVec 67) (x6 : BitVec 67) (x7 : BitVec 67) (x8 : BitVec 67) (x9 : BitVec 32) : BitVec 32 :=
  let w0 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x9) (.slice 3 32 (.const x7))) noInputs
  let w1 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x9) (.slice 3 32 (.const x8))) noInputs
  let w2 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x9) (.slice 3 32 (.const x0))) noInputs
  let w3 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x9) (.slice 3 32 (.const x1))) noInputs
  let w4 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x9) (.slice 3 32 (.const x2))) noInputs
  let w5 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x9) (.slice 3 32 (.const x3))) noInputs
  let w6 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x9) (.slice 3 32 (.const x4))) noInputs
  let w7 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x9) (.slice 3 32 (.const x5))) noInputs
  let w8 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x9) (.slice 3 32 (.const x6))) noInputs
  let w9 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x7)) (.const w0)) noInputs
  let w10 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x8)) (.const w1)) noInputs
  let w11 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x0)) (.const w2)) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x1)) (.const w3)) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x2)) (.const w4)) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x3)) (.const w5)) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x4)) (.const w6)) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x5)) (.const w7)) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x6)) (.const w8)) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w9)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w10)) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w11)) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w12)) noInputs
  let w22 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w13)) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w14)) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w15)) noInputs
  let w25 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w16)) noInputs
  let w26 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w17)) noInputs
  let w27 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x7)) (.const w18) (.const w9)) noInputs
  let w28 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x8)) (.const w19) (.const w10)) noInputs
  let w29 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x0)) (.const w20) (.const w11)) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x1)) (.const w21) (.const w12)) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x2)) (.const w22) (.const w13)) noInputs
  let w32 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x3)) (.const w23) (.const w14)) noInputs
  let w33 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x4)) (.const w24) (.const w15)) noInputs
  let w34 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x5)) (.const w25) (.const w16)) noInputs
  let w35 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x6)) (.const w26) (.const w17)) noInputs
  let w36 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w29) (.const w30)) noInputs
  let w37 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w36) (.const w31)) noInputs
  let w38 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w37) (.const w32)) noInputs
  let w39 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w38) (.const w33)) noInputs
  let w40 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w39) (.const w34)) noInputs
  let w41 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w40) (.const w35)) noInputs
  let w42 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w41) (.const w27)) noInputs
  let w43 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w42) (.const w28)) noInputs
  _root_.LeanRTL.eval (.const w43) noInputs

def sumExp (x0 : BitVec 32) : BitVec 32 :=
  _root_.LeanRTL.eval (.const x0) noInputs

def sumFlags (x0 : BitVec 32) : BitVec 32 :=
  _root_.LeanRTL.eval (.const x0) noInputs

def encode (x0 : BitVec 32) (x1 : BitVec 32) (x2 : BitVec 32) : BitVec 16 :=
  let w0 : BitVec 32 := _root_.LeanRTL.eval (.add (.const x1) (.const (BitVec.ofNat 32 10))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (@_root_.LeanRTL.Expr.concat 2 1 (.slice 1 2 (.const x2)) (.const (BitVec.ofNat 1 0)))) (.const (BitVec.ofNat 32 6))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.eq (.const x2) (.const (BitVec.ofNat 32 2))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.eq (.const x2) (.const (BitVec.ofNat 32 4))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.ult (.const x0) (.const (BitVec.ofNat 32 2147483648)))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.slice 0 1 (.const x2)) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0))))) noInputs
  let w6 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const x0)) noInputs
  let w7 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w4) (.const w6) (.const x0)) noInputs
  let w8 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w4) (.const (BitVec.ofNat 32 32768)) (.const (BitVec.ofNat 32 0))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.not (.ult (.const w7) (.const (BitVec.ofNat 32 65536)))) noInputs
  let w10 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 16 16 (.const (BitVec.ofNat 16 0)) (.slice 16 16 (.const w7))) (.const w7)) noInputs
  let w11 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (.const (BitVec.ofNat 32 16)) (.const (BitVec.ofNat 32 0))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.ult (.const w10) (.const (BitVec.ofNat 32 256)))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w12) (@_root_.LeanRTL.Expr.concat 8 24 (.const (BitVec.ofNat 8 0)) (.slice 8 24 (.const w10))) (.const w10)) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w12) (.const (BitVec.ofNat 32 8)) (.const (BitVec.ofNat 32 0))) noInputs
  let w15 : BitVec 1 := _root_.LeanRTL.eval (.not (.ult (.const w13) (.const (BitVec.ofNat 32 16)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w11) (.const w14)) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w15) (@_root_.LeanRTL.Expr.concat 4 28 (.const (BitVec.ofNat 4 0)) (.slice 4 28 (.const w13))) (.const w13)) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w15) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 0))) noInputs
  let w19 : BitVec 1 := _root_.LeanRTL.eval (.not (.ult (.const w17) (.const (BitVec.ofNat 32 4)))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w16) (.const w18)) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w19) (@_root_.LeanRTL.Expr.concat 2 30 (.const (BitVec.ofNat 2 0)) (.slice 2 30 (.const w17))) (.const w17)) noInputs
  let w22 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w19) (.const (BitVec.ofNat 32 2)) (.const (BitVec.ofNat 32 0))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.not (.ult (.const w21) (.const (BitVec.ofNat 32 2)))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w20) (.const w22)) noInputs
  let w25 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w23) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w26 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w24) (.const w25)) noInputs
  let w27 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w26) (.const x1)) noInputs
  let w28 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w27) (.const (BitVec.ofNat 32 24))) noInputs
  let w29 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w28) (.const (BitVec.ofNat 32 242))) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w29) (.const (BitVec.ofNat 32 242)) (.const w28)) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w30) (.const (BitVec.ofNat 32 24))) noInputs
  let w32 : BitVec 1 := _root_.LeanRTL.eval (.not (.ult (.const w0) (.const w31))) noInputs
  let w33 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w31) (.const w0)) noInputs
  let w34 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w33) (.const (BitVec.ofNat 32 1))) noInputs
  let w35 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w0) (.const w31)) noInputs
  let w36 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w30) (.const (BitVec.ofNat 32 256))) noInputs
  let w37 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w36) (.const (BitVec.ofNat 32 15))) noInputs
  let w38 : BitVec 32 := _root_.LeanRTL.eval (.shl (.const w7) (.const w35)) noInputs
  let w39 : BitVec 32 := _root_.LeanRTL.eval (.shl (.const (BitVec.ofNat 32 1)) (.const w34)) noInputs
  let w40 : BitVec 32 := _root_.LeanRTL.eval (.shr (.const w7) (.const w33)) noInputs
  let w41 : BitVec 32 := _root_.LeanRTL.eval (.shr (.const w7) (.const w34)) noInputs
  let w42 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w39) (.const (BitVec.ofNat 32 1))) noInputs
  let w43 : BitVec 32 := _root_.LeanRTL.eval (.and (.const w7) (.const w42)) noInputs
  let w44 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.const w43) (.const (BitVec.ofNat 32 0)))) noInputs
  let w45 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w44) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.slice 0 1 (.const w40)) (.const (BitVec.ofNat 1 0))))) noInputs
  let w46 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.slice 0 1 (.const w41)) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w45) (.const (BitVec.ofNat 1 0))))) noInputs
  let w47 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w46) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w48 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w40) (.const w47)) noInputs
  let w49 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w32) (.const w38) (.const w48)) noInputs
  let w50 : BitVec 1 := _root_.LeanRTL.eval (.not (.ult (.const w49) (.const (BitVec.ofNat 32 2048)))) noInputs
  let w51 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w50) (@_root_.LeanRTL.Expr.concat 1 31 (.const (BitVec.ofNat 1 0)) (.slice 1 31 (.const w49))) (.const w49)) noInputs
  let w52 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w50) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w53 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w37) (.const w52)) noInputs
  let w54 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w51) (.const (BitVec.ofNat 32 0))))) noInputs
  let w55 : BitVec 1 := _root_.LeanRTL.eval (.not (.ult (.const w53) (.const (BitVec.ofNat 32 31)))) noInputs
  let w56 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w51) (.const (BitVec.ofNat 32 1024))) noInputs
  let w57 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w56) (.const (BitVec.ofNat 32 0)) (.const w53)) noInputs
  let w58 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w8) (@_root_.LeanRTL.Expr.concat 22 10 (.slice 0 22 (.const w57)) (.const (BitVec.ofNat 10 0)))) noInputs
  let w59 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w58) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const w51)))) noInputs
  let w60 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w55) (@_root_.LeanRTL.Expr.concat 17 15 (.slice 15 17 (.const w8)) (@_root_.LeanRTL.Expr.concat 5 10 (.const (BitVec.ofNat 5 31)) (.slice 0 10 (.const w8)))) (.const w59)) noInputs
  let w61 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w54) (.const (BitVec.ofNat 32 0)) (.const w60)) noInputs
  let w62 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (.const (BitVec.ofNat 32 64512)) (.const w61)) noInputs
  let w63 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (.const (BitVec.ofNat 32 31744)) (.const w62)) noInputs
  let w64 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w5) (.const (BitVec.ofNat 32 32767)) (.const w63)) noInputs
  _root_.LeanRTL.eval (.slice 0 16 (.const w64)) noInputs

def cellOutput (x0 : BitVec 16) : BitVec 16 :=
  _root_.LeanRTL.eval (.const x0) noInputs

def skewA0 (x0 : BitVec 256) : BitVec 128 :=
  _root_.LeanRTL.eval (.slice 128 128 (.const x0)) noInputs

def skewA1 (x0 : BitVec 128) : BitVec 128 :=
  _root_.LeanRTL.eval (.const x0) noInputs

def skewA2 (x0 : BitVec 128) : BitVec 128 :=
  _root_.LeanRTL.eval (.const x0) noInputs

def skewB0 (x0 : BitVec 256) : BitVec 128 :=
  _root_.LeanRTL.eval (.slice 128 128 (.const x0)) noInputs

def skewB1 (x0 : BitVec 128) : BitVec 128 :=
  _root_.LeanRTL.eval (.const x0) noInputs

def skewB2 (x0 : BitVec 128) : BitVec 128 :=
  _root_.LeanRTL.eval (.const x0) noInputs

def captureA (x0 : BitVec 4096) : BitVec 4096 :=
  _root_.LeanRTL.eval (.const x0) noInputs

def captureB (x0 : BitVec 2048) : BitVec 2048 :=
  _root_.LeanRTL.eval (.const x0) noInputs

def captureC (x0 : BitVec 2048) : BitVec 2048 :=
  _root_.LeanRTL.eval (.const x0) noInputs

def valid0 (x0 : BitVec 1) (x1 : BitVec 1) : BitVec 1 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const x0) (.const (BitVec.ofNat 1 0))))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const x1) (.const (BitVec.ofNat 1 0))))) noInputs
  _root_.LeanRTL.eval (.const w1) noInputs

def valid1 (x0 : BitVec 1) (x1 : BitVec 1) : BitVec 1 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const x0) (.const (BitVec.ofNat 1 0))))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const x1) (.const (BitVec.ofNat 1 0))))) noInputs
  _root_.LeanRTL.eval (.const w1) noInputs

def valid2 (x0 : BitVec 1) (x1 : BitVec 1) : BitVec 1 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const x0) (.const (BitVec.ofNat 1 0))))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const x1) (.const (BitVec.ofNat 1 0))))) noInputs
  _root_.LeanRTL.eval (.const w1) noInputs

def valid3 (x0 : BitVec 1) (x1 : BitVec 1) : BitVec 1 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const x0) (.const (BitVec.ofNat 1 0))))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const x1) (.const (BitVec.ofNat 1 0))))) noInputs
  _root_.LeanRTL.eval (.const w1) noInputs

def valid4 (x0 : BitVec 1) (x1 : BitVec 1) : BitVec 1 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const x0) (.const (BitVec.ofNat 1 0))))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const x1) (.const (BitVec.ofNat 1 0))))) noInputs
  _root_.LeanRTL.eval (.const w1) noInputs

def valid5 (x0 : BitVec 1) (x1 : BitVec 1) : BitVec 1 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const x0) (.const (BitVec.ofNat 1 0))))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const x1) (.const (BitVec.ofNat 1 0))))) noInputs
  _root_.LeanRTL.eval (.const w1) noInputs

def valid6 (x0 : BitVec 1) (x1 : BitVec 1) : BitVec 1 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const x0) (.const (BitVec.ofNat 1 0))))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const x1) (.const (BitVec.ofNat 1 0))))) noInputs
  _root_.LeanRTL.eval (.const w1) noInputs

def outValid (x0 : BitVec 1) : BitVec 1 :=
  _root_.LeanRTL.eval (.const x0) noInputs

def outData (x0 : BitVec 1) (x1 : BitVec 2048) : BitVec 2048 :=
  let w0 : BitVec 2048 := _root_.LeanRTL.eval (.mux (.const x0) (.const x1) (.const (BitVec.ofNat 2048 0))) noInputs
  _root_.LeanRTL.eval (.const w0) noInputs

end Raw

def cells : TensorCore.RTLGeometry.Cells := [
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
open TensorCore

structure Prepared where
  carry : BitVec 67
  products : List (BitVec 67)
  emax : Word
  flags : Word

structure Accumulated where
  sumBits : Word
  emax : Word
  flags : Word

def prepare (a : BitVec 128) (b : BitVec 128) (c : BitVec 16) : Prepared :=
  let summary := Raw.summary a b c
  ⟨Raw.carry c, [Raw.product0 a b, Raw.product1 a b, Raw.product2 a b, Raw.product3 a b, Raw.product4 a b, Raw.product5 a b, Raw.product6 a b, Raw.product7 a b], summary.1, summary.2⟩

def accumulate (s : Prepared) : Accumulated :=
  let p := fun i => s.products[i]?.getD 0
  ⟨Raw.sum s.carry (p 0) (p 1) (p 2) (p 3) (p 4) (p 5) (p 6) (p 7) s.emax,
   Raw.sumExp s.emax, Raw.sumFlags s.flags⟩

def encode (s : Accumulated) : BitVec 16 :=
  Raw.cellOutput (Raw.encode s.sumBits s.emax s.flags)

structure FDPAState where
  prepared : Prepared
  accumulated : Accumulated
  result : BitVec 16

def fdpaStep (s : FDPAState) (i : CycleSpec.FDPARequest) : FDPAState :=
  let (a, b, c) := i
  ⟨prepare a b c, accumulate s.prepared, encode s.accumulated⟩

def fdpaObserve (s : FDPAState) : BitVec 16 := s.result

def fdpaTrace (s : FDPAState) : List CycleSpec.FDPARequest → List (BitVec 16)
  | [] => []
  | i :: is =>
    let next := fdpaStep s i
    fdpaObserve next :: fdpaTrace next is

structure DPAState where
  g0_prep : Prepared
  g0_acc : Accumulated
  carry1 : BitVec 16
  a1_q0 : BitVec 128
  a1_q1 : BitVec 128
  a1_q2 : BitVec 128
  b1_q0 : BitVec 128
  b1_q1 : BitVec 128
  b1_q2 : BitVec 128
  g1_prep : Prepared
  g1_acc : Accumulated
  result : BitVec 16

def dpaStep (s : DPAState) (i : CycleSpec.DPARequest) : DPAState :=
  let (a, b, c) := i
  { g0_prep := prepare (a.extractLsb' 0 128) (b.extractLsb' 0 128) c
    g0_acc := accumulate s.g0_prep
    carry1 := encode s.g0_acc
    a1_q0 := Raw.skewA0 a
    a1_q1 := Raw.skewA1 s.a1_q0
    a1_q2 := Raw.skewA2 s.a1_q1
    b1_q0 := Raw.skewB0 b
    b1_q1 := Raw.skewB1 s.b1_q0
    b1_q2 := Raw.skewB2 s.b1_q1
    g1_prep := prepare s.a1_q2 s.b1_q2 s.carry1
    g1_acc := accumulate s.g1_prep
    result := encode s.g1_acc }

def dpaObserve (s : DPAState) : BitVec 16 := s.result

def dpaTrace (s : DPAState) : List CycleSpec.DPARequest → List (BitVec 16)
  | [] => []
  | i :: is =>
    let next := dpaStep s i
    dpaObserve next :: dpaTrace next is

def rowVec (a : A shape 16) (i : Nat) : BitVec 256 :=
  let (r, _, _) := RTLGeometry.CellAt cells i
  getLane 256 r a

def colVec (b : B shape 16) (i : Nat) : BitVec 256 :=
  let (_, s, _) := RTLGeometry.CellAt cells i
  pack 16 16 (fun j => getLane 16 (j * shape.n + s) b)

def cellC (c : Tile shape 16) (i : Nat) : BitVec 16 :=
  let (_, _, ci) := RTLGeometry.CellAt cells i
  getLane 16 ci c

def prepareTile0 (a : A shape 16) (b : B shape 16) (c : Tile shape 16) (i : Nat) : Prepared :=
  prepare ((rowVec a i).extractLsb' 0 128) ((colVec b i).extractLsb' 0 128) (cellC c i)

def skewTileA0 (a : A shape 16) (i : Nat) : BitVec 128 := Raw.skewA0 (rowVec a i)
def skewTileA1 (s : Nat → BitVec 128) (i : Nat) : BitVec 128 := Raw.skewA1 (s i)
def skewTileA2 (s : Nat → BitVec 128) (i : Nat) : BitVec 128 := Raw.skewA2 (s i)

def skewTileB0 (b : B shape 16) (i : Nat) : BitVec 128 := Raw.skewB0 (colVec b i)
def skewTileB1 (s : Nat → BitVec 128) (i : Nat) : BitVec 128 := Raw.skewB1 (s i)
def skewTileB2 (s : Nat → BitVec 128) (i : Nat) : BitVec 128 := Raw.skewB2 (s i)

def accumulateTile (s : Nat → Prepared) (i : Nat) : Accumulated :=
  accumulate (s i)

def encodeCells (s : Nat → Accumulated) (i : Nat) : BitVec 16 :=
  encode (s i)

def prepareTile1 (a1 : Nat → BitVec 128) (b1 : Nat → BitVec 128)
    (carry1 : Nat → BitVec 16) (i : Nat) : Prepared :=
  prepare (a1 i) (b1 i) (carry1 i)

def encodeTile (s : Nat → Accumulated) : Tile shape 16 :=
  pack 16 (shape.m * shape.n) (fun i => encode (s i))

structure State where
  a_q : A shape 16
  b_q : B shape 16
  c_q : Tile shape 16
  g0_prep_q : Nat → Prepared
  g0_acc_q : Nat → Accumulated
  carry1_q : Nat → BitVec 16
  a1_q0 : Nat → BitVec 128
  a1_q1 : Nat → BitVec 128
  a1_q2 : Nat → BitVec 128
  b1_q0 : Nat → BitVec 128
  b1_q1 : Nat → BitVec 128
  b1_q2 : Nat → BitVec 128
  g1_prep_q : Nat → Prepared
  g1_acc_q : Nat → Accumulated
  result_q : Tile shape 16
  valid_q0 : Bool
  valid_q1 : Bool
  valid_q2 : Bool
  valid_q3 : Bool
  valid_q4 : Bool
  valid_q5 : Bool
  out_valid : Bool

def step (s : State) (i : CycleSpec.Input) : State :=
  let (ia, ib, ic) := i.data
  { a_q := Raw.captureA ia
    b_q := Raw.captureB ib
    c_q := Raw.captureC ic
    g0_prep_q := prepareTile0 s.a_q s.b_q s.c_q
    g0_acc_q := accumulateTile s.g0_prep_q
    carry1_q := encodeCells s.g0_acc_q
    a1_q0 := skewTileA0 s.a_q
    a1_q1 := skewTileA1 s.a1_q0
    a1_q2 := skewTileA2 s.a1_q1
    b1_q0 := skewTileB0 s.b_q
    b1_q1 := skewTileB1 s.b1_q0
    b1_q2 := skewTileB2 s.b1_q1
    g1_prep_q := prepareTile1 s.a1_q2 s.b1_q2 s.carry1_q
    g1_acc_q := accumulateTile s.g1_prep_q
    result_q := encodeTile s.g1_acc_q
    valid_q0 := (Raw.valid0 (BitVec.ofBool i.rst) (BitVec.ofBool i.in_valid)).getLsbD 0
    valid_q1 := (Raw.valid1 (BitVec.ofBool i.rst) (BitVec.ofBool s.valid_q0)).getLsbD 0
    valid_q2 := (Raw.valid2 (BitVec.ofBool i.rst) (BitVec.ofBool s.valid_q1)).getLsbD 0
    valid_q3 := (Raw.valid3 (BitVec.ofBool i.rst) (BitVec.ofBool s.valid_q2)).getLsbD 0
    valid_q4 := (Raw.valid4 (BitVec.ofBool i.rst) (BitVec.ofBool s.valid_q3)).getLsbD 0
    valid_q5 := (Raw.valid5 (BitVec.ofBool i.rst) (BitVec.ofBool s.valid_q4)).getLsbD 0
    out_valid := (Raw.valid6 (BitVec.ofBool i.rst) (BitVec.ofBool s.valid_q5)).getLsbD 0 }

def observe (s : State) : CycleSpec.Output :=
  ⟨(Raw.outValid (BitVec.ofBool s.out_valid)).getLsbD 0,
   Raw.outData (BitVec.ofBool s.out_valid) s.result_q⟩

def trace (s : State) : List CycleSpec.Input → List CycleSpec.Output
  | [] => []
  | i :: is =>
    let next := step s i
    observe next :: trace next is

end TensorCore.AdaLovelace.hmma_16816_f16.CycleRTL
