import LeanRTL.Core.Semantics
import TensorCore.Arithmetic.T_FDPA
import TensorCore.AdaLovelace.QMMA_16832_F16_E5M2_E5M2.seq.spec

namespace TensorCore.AdaLovelace.qmma_16832_f16_e5m2_e5m2.CycleRTL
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 29 38 (.slice 0 29 (.const w7)) (@_root_.LeanRTL.Expr.concat 3 35 (.const (BitVec.ofNat 3 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w12) (@_root_.LeanRTL.Expr.concat 1 2 (.slice 15 1 (.const x0)) (@_root_.LeanRTL.Expr.concat 1 1 (.const w10) (.const w3)))))) noInputs

def product0 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 0 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 0 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 0 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 0 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 7 1 (.const x0)) (.slice 7 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 0 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 0 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 0 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 0 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product1 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 8 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 8 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 8 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 8 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 15 1 (.const x0)) (.slice 15 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 8 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 8 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 8 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 8 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product2 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 16 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 16 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 16 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 16 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 23 1 (.const x0)) (.slice 23 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 16 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 16 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 16 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 16 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product3 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 24 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 24 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 24 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 24 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 31 1 (.const x0)) (.slice 31 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 24 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 24 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 24 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 24 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product4 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 32 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 32 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x1)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x0)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 32 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 32 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 39 1 (.const x0)) (.slice 39 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 32 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 32 2 (.const x1)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 32 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 32 2 (.const x0)))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w14) (.const (BitVec.ofNat 32 256))) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w15) (.const (BitVec.ofNat 32 256))) noInputs
  let w20 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w16) (.const (BitVec.ofNat 32 0))))) noInputs
  let w21 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w17) (.const (BitVec.ofNat 32 0))))) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0))))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0))))) noInputs
  let w24 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w20) (.const (BitVec.ofNat 1 0))))) noInputs
  let w25 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w21) (.const (BitVec.ofNat 1 0))))) noInputs
  let w26 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w22) (.const (BitVec.ofNat 1 0))))) noInputs
  let w27 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w26) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w24) (.const (BitVec.ofNat 1 0))))) noInputs
  let w28 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w27) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w25) (.const (BitVec.ofNat 1 0))))) noInputs
  let w29 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w17) (.const w16)) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w18) (.const (BitVec.ofNat 32 15))) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w19) (.const (BitVec.ofNat 32 15))) noInputs
  let w32 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w31) (.const w30)) noInputs
  let w33 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w29) (.const (BitVec.ofNat 32 0))))) noInputs
  let w34 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w32) (.const (BitVec.ofNat 32 256))) noInputs
  let w35 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w33) (.const (BitVec.ofNat 32 236)) (.const w34)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product5 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 40 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 40 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 40 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 40 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 47 1 (.const x0)) (.slice 47 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 40 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 40 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 40 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 40 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product6 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 48 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 48 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 48 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 48 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 55 1 (.const x0)) (.slice 55 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 48 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 48 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 48 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 48 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product7 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 56 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 56 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 56 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 56 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 63 1 (.const x0)) (.slice 63 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 56 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 56 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 56 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 56 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product8 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 64 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 64 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 64 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 64 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 71 1 (.const x0)) (.slice 71 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 64 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 64 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 64 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 64 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product9 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 72 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 72 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 72 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 72 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 79 1 (.const x0)) (.slice 79 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 72 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 72 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 72 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 72 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product10 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 80 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 80 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 80 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 80 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 87 1 (.const x0)) (.slice 87 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 80 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 80 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 80 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 80 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product11 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 88 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 88 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 88 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 88 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 95 1 (.const x0)) (.slice 95 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 88 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 88 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 88 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 88 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product12 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 96 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 96 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 96 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 96 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 103 1 (.const x0)) (.slice 103 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 96 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 96 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 96 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 96 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product13 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 104 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 104 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 104 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 104 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 111 1 (.const x0)) (.slice 111 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 104 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 104 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 104 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 104 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product14 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 112 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 112 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 112 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 112 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 119 1 (.const x0)) (.slice 119 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 112 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 112 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 112 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 112 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def product15 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 120 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 120 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 120 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 120 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 127 1 (.const x0)) (.slice 127 1 (.const x1)))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 120 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 120 2 (.const x0)))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 120 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 120 2 (.const x1)))) noInputs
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
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 23 44 (.slice 0 23 (.const w29)) (@_root_.LeanRTL.Expr.concat 9 35 (.const (BitVec.ofNat 9 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w35) (@_root_.LeanRTL.Expr.concat 1 2 (.const w13) (@_root_.LeanRTL.Expr.concat 1 1 (.const w28) (.const w8)))))) noInputs

def summary (x0 : BitVec 128) (x1 : BitVec 128) (x2 : BitVec 16) : BitVec 32 × BitVec 32 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w14 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w15 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w16 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w17 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w18 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w19 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w20 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w21 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x2))) (.const (BitVec.ofNat 32 31))) noInputs
  let w24 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w25 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w26 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w27 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w28 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w29 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w30 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w31 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1))) (.const (BitVec.ofNat 32 31))) noInputs
  let w32 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x0))) (.const (BitVec.ofNat 32 31))) noInputs
  let w33 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w34 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w35 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w36 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w37 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w38 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w39 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w40 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w41 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w42 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w43 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w44 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w45 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w46 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w47 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w48 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w49 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w50 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w51 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w52 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w53 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w54 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w55 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w56 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x2))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w57 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w58 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w59 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w60 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w61 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w62 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w63 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w64 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w65 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w66 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 32 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w67 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 40 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w68 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 40 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w69 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 48 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w70 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 48 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w71 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 56 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w72 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 56 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w73 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 64 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w74 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 64 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w75 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 72 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w76 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 72 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w77 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 80 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w78 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 80 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w79 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 88 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w80 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 88 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w81 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 96 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w82 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 96 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w83 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 104 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w84 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 104 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w85 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 112 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w86 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 112 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w87 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 120 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w88 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 120 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w89 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x2))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w90 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 0 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w91 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 0 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w92 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 8 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w93 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 8 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w94 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 16 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w95 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 16 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w96 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 24 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w97 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 24 2 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w98 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 32 2 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w99 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w66) (.const (BitVec.ofNat 1 0))))) noInputs
  let w100 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w67) (.const (BitVec.ofNat 1 0))))) noInputs
  let w101 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w2) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w68) (.const (BitVec.ofNat 1 0))))) noInputs
  let w102 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w3) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w69) (.const (BitVec.ofNat 1 0))))) noInputs
  let w103 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w70) (.const (BitVec.ofNat 1 0))))) noInputs
  let w104 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w71) (.const (BitVec.ofNat 1 0))))) noInputs
  let w105 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w72) (.const (BitVec.ofNat 1 0))))) noInputs
  let w106 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w73) (.const (BitVec.ofNat 1 0))))) noInputs
  let w107 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w8) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w74) (.const (BitVec.ofNat 1 0))))) noInputs
  let w108 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w9) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w75) (.const (BitVec.ofNat 1 0))))) noInputs
  let w109 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w10) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w76) (.const (BitVec.ofNat 1 0))))) noInputs
  let w110 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w77) (.const (BitVec.ofNat 1 0))))) noInputs
  let w111 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w78) (.const (BitVec.ofNat 1 0))))) noInputs
  let w112 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w13) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w79) (.const (BitVec.ofNat 1 0))))) noInputs
  let w113 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w14) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w80) (.const (BitVec.ofNat 1 0))))) noInputs
  let w114 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w15) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w81) (.const (BitVec.ofNat 1 0))))) noInputs
  let w115 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w16) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w82) (.const (BitVec.ofNat 1 0))))) noInputs
  let w116 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w17) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w83) (.const (BitVec.ofNat 1 0))))) noInputs
  let w117 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w18) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w84) (.const (BitVec.ofNat 1 0))))) noInputs
  let w118 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w19) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w85) (.const (BitVec.ofNat 1 0))))) noInputs
  let w119 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w20) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w86) (.const (BitVec.ofNat 1 0))))) noInputs
  let w120 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w21) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w87) (.const (BitVec.ofNat 1 0))))) noInputs
  let w121 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w22) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w88) (.const (BitVec.ofNat 1 0))))) noInputs
  let w122 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w89) (.const (BitVec.ofNat 1 0))))) noInputs
  let w123 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w24) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w90) (.const (BitVec.ofNat 1 0))))) noInputs
  let w124 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w25) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w91) (.const (BitVec.ofNat 1 0))))) noInputs
  let w125 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w26) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w92) (.const (BitVec.ofNat 1 0))))) noInputs
  let w126 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w27) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w93) (.const (BitVec.ofNat 1 0))))) noInputs
  let w127 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w28) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w94) (.const (BitVec.ofNat 1 0))))) noInputs
  let w128 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w29) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w95) (.const (BitVec.ofNat 1 0))))) noInputs
  let w129 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w30) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w96) (.const (BitVec.ofNat 1 0))))) noInputs
  let w130 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w31) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w97) (.const (BitVec.ofNat 1 0))))) noInputs
  let w131 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w32) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w98) (.const (BitVec.ofNat 1 0))))) noInputs
  let w132 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w131) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w99) (.const (BitVec.ofNat 1 0))))) noInputs
  let w133 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w100) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w101) (.const (BitVec.ofNat 1 0))))) noInputs
  let w134 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w102) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w103) (.const (BitVec.ofNat 1 0))))) noInputs
  let w135 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w104) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w105) (.const (BitVec.ofNat 1 0))))) noInputs
  let w136 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w106) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w107) (.const (BitVec.ofNat 1 0))))) noInputs
  let w137 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w108) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w109) (.const (BitVec.ofNat 1 0))))) noInputs
  let w138 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w110) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w111) (.const (BitVec.ofNat 1 0))))) noInputs
  let w139 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w112) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w113) (.const (BitVec.ofNat 1 0))))) noInputs
  let w140 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w114) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w115) (.const (BitVec.ofNat 1 0))))) noInputs
  let w141 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w116) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w117) (.const (BitVec.ofNat 1 0))))) noInputs
  let w142 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w118) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w119) (.const (BitVec.ofNat 1 0))))) noInputs
  let w143 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w120) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w121) (.const (BitVec.ofNat 1 0))))) noInputs
  let w144 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w123) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w124) (.const (BitVec.ofNat 1 0))))) noInputs
  let w145 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w125) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w126) (.const (BitVec.ofNat 1 0))))) noInputs
  let w146 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w127) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w128) (.const (BitVec.ofNat 1 0))))) noInputs
  let w147 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w129) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w130) (.const (BitVec.ofNat 1 0))))) noInputs
  let w148 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x1)))) noInputs
  let w149 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0)))) noInputs
  let w150 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1)))) noInputs
  let w151 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x0)))) noInputs
  let w152 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x1)))) noInputs
  let w153 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0)))) noInputs
  let w154 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1)))) noInputs
  let w155 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x0)))) noInputs
  let w156 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x1)))) noInputs
  let w157 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0)))) noInputs
  let w158 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1)))) noInputs
  let w159 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x0)))) noInputs
  let w160 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x1)))) noInputs
  let w161 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0)))) noInputs
  let w162 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1)))) noInputs
  let w163 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x0)))) noInputs
  let w164 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x1)))) noInputs
  let w165 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0)))) noInputs
  let w166 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1)))) noInputs
  let w167 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x0)))) noInputs
  let w168 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x1)))) noInputs
  let w169 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0)))) noInputs
  let w170 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1)))) noInputs
  let w171 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x2)))) noInputs
  let w172 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x0)))) noInputs
  let w173 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x1)))) noInputs
  let w174 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0)))) noInputs
  let w175 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1)))) noInputs
  let w176 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x0)))) noInputs
  let w177 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x1)))) noInputs
  let w178 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0)))) noInputs
  let w179 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1)))) noInputs
  let w180 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x0)))) noInputs
  let w181 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 32 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w182 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 40 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w183 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 40 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w184 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 48 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w185 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 48 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w186 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 56 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w187 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 56 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w188 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 64 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w189 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 64 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w190 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 72 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w191 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 72 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w192 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 80 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w193 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 80 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w194 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 88 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w195 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 88 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w196 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 96 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w197 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 96 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w198 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 104 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w199 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 104 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w200 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 112 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w201 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 112 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w202 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 120 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w203 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 120 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w204 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x2))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w205 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 0 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w206 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 0 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w207 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 8 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w208 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 8 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w209 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 16 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w210 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 16 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w211 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 24 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w212 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 24 2 (.const x1))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w213 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 32 2 (.const x0))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w214 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 39 1 (.const x0)) (.slice 39 1 (.const x1)))) noInputs
  let w215 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 47 1 (.const x0)) (.slice 47 1 (.const x1)))) noInputs
  let w216 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 55 1 (.const x0)) (.slice 55 1 (.const x1)))) noInputs
  let w217 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 63 1 (.const x0)) (.slice 63 1 (.const x1)))) noInputs
  let w218 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 71 1 (.const x0)) (.slice 71 1 (.const x1)))) noInputs
  let w219 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 79 1 (.const x0)) (.slice 79 1 (.const x1)))) noInputs
  let w220 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 87 1 (.const x0)) (.slice 87 1 (.const x1)))) noInputs
  let w221 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 95 1 (.const x0)) (.slice 95 1 (.const x1)))) noInputs
  let w222 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 103 1 (.const x0)) (.slice 103 1 (.const x1)))) noInputs
  let w223 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 111 1 (.const x0)) (.slice 111 1 (.const x1)))) noInputs
  let w224 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 119 1 (.const x0)) (.slice 119 1 (.const x1)))) noInputs
  let w225 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 127 1 (.const x0)) (.slice 127 1 (.const x1)))) noInputs
  let w226 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 7 1 (.const x0)) (.slice 7 1 (.const x1)))) noInputs
  let w227 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 15 1 (.const x0)) (.slice 15 1 (.const x1)))) noInputs
  let w228 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 23 1 (.const x0)) (.slice 23 1 (.const x1)))) noInputs
  let w229 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 31 1 (.const x0)) (.slice 31 1 (.const x1)))) noInputs
  let w230 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w148) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w231 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w149) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w232 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w150) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 42 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w233 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w151) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w234 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w152) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 50 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w235 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w153) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w236 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w154) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 58 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w237 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w155) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w238 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w156) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 66 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w239 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w157) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w240 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w158) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 74 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w241 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w159) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w242 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w160) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 82 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w243 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w161) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w244 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w162) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 90 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w245 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w163) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w246 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w164) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 98 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w247 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w165) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w248 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w166) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 106 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w249 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w167) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w250 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w168) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 114 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w251 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w169) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w252 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w170) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 122 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w253 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w171) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x2))) (.const (BitVec.ofNat 32 1))) noInputs
  let w254 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w172) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w255 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w173) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 2 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w256 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w174) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w257 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w175) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w258 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w176) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w259 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w177) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 18 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w260 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w178) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w261 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w179) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 26 5 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w262 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w180) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 34 5 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w263 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w33) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 32 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 32 2 (.const x1)))) noInputs
  let w264 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w34) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 40 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 40 2 (.const x0)))) noInputs
  let w265 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w35) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 40 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 40 2 (.const x1)))) noInputs
  let w266 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w36) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 48 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 48 2 (.const x0)))) noInputs
  let w267 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w37) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 48 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 48 2 (.const x1)))) noInputs
  let w268 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w38) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 56 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 56 2 (.const x0)))) noInputs
  let w269 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w39) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 56 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 56 2 (.const x1)))) noInputs
  let w270 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w40) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 64 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 64 2 (.const x0)))) noInputs
  let w271 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w41) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 64 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 64 2 (.const x1)))) noInputs
  let w272 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w42) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 72 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 72 2 (.const x0)))) noInputs
  let w273 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w43) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 72 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 72 2 (.const x1)))) noInputs
  let w274 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w44) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 80 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 80 2 (.const x0)))) noInputs
  let w275 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w45) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 80 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 80 2 (.const x1)))) noInputs
  let w276 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w46) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 88 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 88 2 (.const x0)))) noInputs
  let w277 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w47) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 88 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 88 2 (.const x1)))) noInputs
  let w278 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w48) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 96 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 96 2 (.const x0)))) noInputs
  let w279 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w49) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 96 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 96 2 (.const x1)))) noInputs
  let w280 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w50) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 104 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 104 2 (.const x0)))) noInputs
  let w281 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w51) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 104 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 104 2 (.const x1)))) noInputs
  let w282 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w52) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 112 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 112 2 (.const x0)))) noInputs
  let w283 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w53) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 112 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 112 2 (.const x1)))) noInputs
  let w284 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w54) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 120 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 120 2 (.const x0)))) noInputs
  let w285 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w55) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 120 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 120 2 (.const x1)))) noInputs
  let w286 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w56) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x2))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 0 10 (.const x2)))) noInputs
  let w287 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w57) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 0 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 0 2 (.const x0)))) noInputs
  let w288 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w58) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 0 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 0 2 (.const x1)))) noInputs
  let w289 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w59) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 8 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 8 2 (.const x0)))) noInputs
  let w290 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w60) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 8 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 8 2 (.const x1)))) noInputs
  let w291 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w61) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 16 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 16 2 (.const x0)))) noInputs
  let w292 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w62) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 16 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 16 2 (.const x1)))) noInputs
  let w293 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w63) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 24 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 24 2 (.const x0)))) noInputs
  let w294 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w64) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 24 2 (.const x1))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 24 2 (.const x1)))) noInputs
  let w295 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w65) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 0)) (.slice 32 2 (.const x0))) (@_root_.LeanRTL.Expr.concat 30 2 (.const (BitVec.ofNat 30 1)) (.slice 32 2 (.const x0)))) noInputs
  let w296 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w214) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w297 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w132) (.const w296) (.const (BitVec.ofNat 32 0))) noInputs
  let w298 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w215) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w299 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w133) (.const w298) (.const (BitVec.ofNat 32 0))) noInputs
  let w300 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w216) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w301 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w134) (.const w300) (.const (BitVec.ofNat 32 0))) noInputs
  let w302 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w217) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w303 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w135) (.const w302) (.const (BitVec.ofNat 32 0))) noInputs
  let w304 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w218) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w305 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w136) (.const w304) (.const (BitVec.ofNat 32 0))) noInputs
  let w306 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w219) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w307 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w137) (.const w306) (.const (BitVec.ofNat 32 0))) noInputs
  let w308 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w220) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w309 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w138) (.const w308) (.const (BitVec.ofNat 32 0))) noInputs
  let w310 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w221) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w311 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w139) (.const w310) (.const (BitVec.ofNat 32 0))) noInputs
  let w312 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w222) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w313 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w140) (.const w312) (.const (BitVec.ofNat 32 0))) noInputs
  let w314 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w223) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w315 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w141) (.const w314) (.const (BitVec.ofNat 32 0))) noInputs
  let w316 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w224) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w317 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w142) (.const w316) (.const (BitVec.ofNat 32 0))) noInputs
  let w318 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w225) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w319 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w143) (.const w318) (.const (BitVec.ofNat 32 0))) noInputs
  let w320 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 15 1 (.const x2)) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w321 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w122) (.const w320) (.const (BitVec.ofNat 32 0))) noInputs
  let w322 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w226) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w323 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w144) (.const w322) (.const (BitVec.ofNat 32 0))) noInputs
  let w324 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w227) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w325 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w145) (.const w324) (.const (BitVec.ofNat 32 0))) noInputs
  let w326 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w228) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w327 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w146) (.const w326) (.const (BitVec.ofNat 32 0))) noInputs
  let w328 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w229) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w329 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w147) (.const w328) (.const (BitVec.ofNat 32 0))) noInputs
  let w330 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w230) (.const (BitVec.ofNat 32 256))) noInputs
  let w331 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w231) (.const (BitVec.ofNat 32 256))) noInputs
  let w332 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w232) (.const (BitVec.ofNat 32 256))) noInputs
  let w333 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w233) (.const (BitVec.ofNat 32 256))) noInputs
  let w334 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w234) (.const (BitVec.ofNat 32 256))) noInputs
  let w335 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w235) (.const (BitVec.ofNat 32 256))) noInputs
  let w336 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w236) (.const (BitVec.ofNat 32 256))) noInputs
  let w337 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w237) (.const (BitVec.ofNat 32 256))) noInputs
  let w338 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w238) (.const (BitVec.ofNat 32 256))) noInputs
  let w339 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w239) (.const (BitVec.ofNat 32 256))) noInputs
  let w340 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w240) (.const (BitVec.ofNat 32 256))) noInputs
  let w341 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w241) (.const (BitVec.ofNat 32 256))) noInputs
  let w342 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w242) (.const (BitVec.ofNat 32 256))) noInputs
  let w343 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w243) (.const (BitVec.ofNat 32 256))) noInputs
  let w344 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w244) (.const (BitVec.ofNat 32 256))) noInputs
  let w345 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w245) (.const (BitVec.ofNat 32 256))) noInputs
  let w346 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w246) (.const (BitVec.ofNat 32 256))) noInputs
  let w347 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w247) (.const (BitVec.ofNat 32 256))) noInputs
  let w348 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w248) (.const (BitVec.ofNat 32 256))) noInputs
  let w349 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w249) (.const (BitVec.ofNat 32 256))) noInputs
  let w350 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w250) (.const (BitVec.ofNat 32 256))) noInputs
  let w351 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w251) (.const (BitVec.ofNat 32 256))) noInputs
  let w352 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w252) (.const (BitVec.ofNat 32 256))) noInputs
  let w353 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w253) (.const (BitVec.ofNat 32 256))) noInputs
  let w354 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w254) (.const (BitVec.ofNat 32 256))) noInputs
  let w355 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w255) (.const (BitVec.ofNat 32 256))) noInputs
  let w356 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w256) (.const (BitVec.ofNat 32 256))) noInputs
  let w357 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w257) (.const (BitVec.ofNat 32 256))) noInputs
  let w358 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w258) (.const (BitVec.ofNat 32 256))) noInputs
  let w359 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w259) (.const (BitVec.ofNat 32 256))) noInputs
  let w360 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w260) (.const (BitVec.ofNat 32 256))) noInputs
  let w361 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w261) (.const (BitVec.ofNat 32 256))) noInputs
  let w362 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w262) (.const (BitVec.ofNat 32 256))) noInputs
  let w363 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w286) (.const (BitVec.ofNat 32 0))))) noInputs
  let w364 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w263) (.const (BitVec.ofNat 32 0))))) noInputs
  let w365 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w295) (.const (BitVec.ofNat 32 0))))) noInputs
  let w366 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w265) (.const (BitVec.ofNat 32 0))))) noInputs
  let w367 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w264) (.const (BitVec.ofNat 32 0))))) noInputs
  let w368 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w267) (.const (BitVec.ofNat 32 0))))) noInputs
  let w369 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w266) (.const (BitVec.ofNat 32 0))))) noInputs
  let w370 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w269) (.const (BitVec.ofNat 32 0))))) noInputs
  let w371 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w268) (.const (BitVec.ofNat 32 0))))) noInputs
  let w372 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w271) (.const (BitVec.ofNat 32 0))))) noInputs
  let w373 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w270) (.const (BitVec.ofNat 32 0))))) noInputs
  let w374 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w273) (.const (BitVec.ofNat 32 0))))) noInputs
  let w375 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w272) (.const (BitVec.ofNat 32 0))))) noInputs
  let w376 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w275) (.const (BitVec.ofNat 32 0))))) noInputs
  let w377 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w274) (.const (BitVec.ofNat 32 0))))) noInputs
  let w378 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w277) (.const (BitVec.ofNat 32 0))))) noInputs
  let w379 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w276) (.const (BitVec.ofNat 32 0))))) noInputs
  let w380 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w279) (.const (BitVec.ofNat 32 0))))) noInputs
  let w381 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w278) (.const (BitVec.ofNat 32 0))))) noInputs
  let w382 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w281) (.const (BitVec.ofNat 32 0))))) noInputs
  let w383 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w280) (.const (BitVec.ofNat 32 0))))) noInputs
  let w384 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w283) (.const (BitVec.ofNat 32 0))))) noInputs
  let w385 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w282) (.const (BitVec.ofNat 32 0))))) noInputs
  let w386 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w285) (.const (BitVec.ofNat 32 0))))) noInputs
  let w387 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w284) (.const (BitVec.ofNat 32 0))))) noInputs
  let w388 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w288) (.const (BitVec.ofNat 32 0))))) noInputs
  let w389 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w287) (.const (BitVec.ofNat 32 0))))) noInputs
  let w390 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w290) (.const (BitVec.ofNat 32 0))))) noInputs
  let w391 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w289) (.const (BitVec.ofNat 32 0))))) noInputs
  let w392 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w292) (.const (BitVec.ofNat 32 0))))) noInputs
  let w393 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w291) (.const (BitVec.ofNat 32 0))))) noInputs
  let w394 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w294) (.const (BitVec.ofNat 32 0))))) noInputs
  let w395 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w293) (.const (BitVec.ofNat 32 0))))) noInputs
  let w396 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w181) (.const (BitVec.ofNat 1 0))))) noInputs
  let w397 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w182) (.const (BitVec.ofNat 1 0))))) noInputs
  let w398 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w2) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w183) (.const (BitVec.ofNat 1 0))))) noInputs
  let w399 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w3) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w184) (.const (BitVec.ofNat 1 0))))) noInputs
  let w400 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w185) (.const (BitVec.ofNat 1 0))))) noInputs
  let w401 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w186) (.const (BitVec.ofNat 1 0))))) noInputs
  let w402 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w187) (.const (BitVec.ofNat 1 0))))) noInputs
  let w403 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w188) (.const (BitVec.ofNat 1 0))))) noInputs
  let w404 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w8) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w189) (.const (BitVec.ofNat 1 0))))) noInputs
  let w405 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w9) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w190) (.const (BitVec.ofNat 1 0))))) noInputs
  let w406 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w10) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w191) (.const (BitVec.ofNat 1 0))))) noInputs
  let w407 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w11) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w192) (.const (BitVec.ofNat 1 0))))) noInputs
  let w408 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w12) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w193) (.const (BitVec.ofNat 1 0))))) noInputs
  let w409 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w13) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w194) (.const (BitVec.ofNat 1 0))))) noInputs
  let w410 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w14) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w195) (.const (BitVec.ofNat 1 0))))) noInputs
  let w411 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w15) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w196) (.const (BitVec.ofNat 1 0))))) noInputs
  let w412 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w16) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w197) (.const (BitVec.ofNat 1 0))))) noInputs
  let w413 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w17) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w198) (.const (BitVec.ofNat 1 0))))) noInputs
  let w414 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w18) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w199) (.const (BitVec.ofNat 1 0))))) noInputs
  let w415 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w19) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w200) (.const (BitVec.ofNat 1 0))))) noInputs
  let w416 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w20) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w201) (.const (BitVec.ofNat 1 0))))) noInputs
  let w417 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w21) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w202) (.const (BitVec.ofNat 1 0))))) noInputs
  let w418 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w22) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w203) (.const (BitVec.ofNat 1 0))))) noInputs
  let w419 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w204) (.const (BitVec.ofNat 1 0))))) noInputs
  let w420 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w24) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w205) (.const (BitVec.ofNat 1 0))))) noInputs
  let w421 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w25) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w206) (.const (BitVec.ofNat 1 0))))) noInputs
  let w422 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w26) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w207) (.const (BitVec.ofNat 1 0))))) noInputs
  let w423 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w27) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w208) (.const (BitVec.ofNat 1 0))))) noInputs
  let w424 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w28) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w209) (.const (BitVec.ofNat 1 0))))) noInputs
  let w425 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w29) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w210) (.const (BitVec.ofNat 1 0))))) noInputs
  let w426 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w30) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w211) (.const (BitVec.ofNat 1 0))))) noInputs
  let w427 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w31) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w212) (.const (BitVec.ofNat 1 0))))) noInputs
  let w428 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w32) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w213) (.const (BitVec.ofNat 1 0))))) noInputs
  let w429 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w131) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w364) (.const (BitVec.ofNat 1 0))))) noInputs
  let w430 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w99) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w365) (.const (BitVec.ofNat 1 0))))) noInputs
  let w431 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w100) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w366) (.const (BitVec.ofNat 1 0))))) noInputs
  let w432 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w101) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w367) (.const (BitVec.ofNat 1 0))))) noInputs
  let w433 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w102) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w368) (.const (BitVec.ofNat 1 0))))) noInputs
  let w434 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w103) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w369) (.const (BitVec.ofNat 1 0))))) noInputs
  let w435 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w104) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w370) (.const (BitVec.ofNat 1 0))))) noInputs
  let w436 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w105) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w371) (.const (BitVec.ofNat 1 0))))) noInputs
  let w437 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w106) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w372) (.const (BitVec.ofNat 1 0))))) noInputs
  let w438 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w107) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w373) (.const (BitVec.ofNat 1 0))))) noInputs
  let w439 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w108) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w374) (.const (BitVec.ofNat 1 0))))) noInputs
  let w440 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w109) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w375) (.const (BitVec.ofNat 1 0))))) noInputs
  let w441 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w110) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w376) (.const (BitVec.ofNat 1 0))))) noInputs
  let w442 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w111) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w377) (.const (BitVec.ofNat 1 0))))) noInputs
  let w443 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w112) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w378) (.const (BitVec.ofNat 1 0))))) noInputs
  let w444 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w113) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w379) (.const (BitVec.ofNat 1 0))))) noInputs
  let w445 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w114) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w380) (.const (BitVec.ofNat 1 0))))) noInputs
  let w446 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w115) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w381) (.const (BitVec.ofNat 1 0))))) noInputs
  let w447 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w116) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w382) (.const (BitVec.ofNat 1 0))))) noInputs
  let w448 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w117) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w383) (.const (BitVec.ofNat 1 0))))) noInputs
  let w449 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w118) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w384) (.const (BitVec.ofNat 1 0))))) noInputs
  let w450 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w119) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w385) (.const (BitVec.ofNat 1 0))))) noInputs
  let w451 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w120) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w386) (.const (BitVec.ofNat 1 0))))) noInputs
  let w452 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w121) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w387) (.const (BitVec.ofNat 1 0))))) noInputs
  let w453 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w123) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w388) (.const (BitVec.ofNat 1 0))))) noInputs
  let w454 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w124) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w389) (.const (BitVec.ofNat 1 0))))) noInputs
  let w455 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w125) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w390) (.const (BitVec.ofNat 1 0))))) noInputs
  let w456 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w126) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w391) (.const (BitVec.ofNat 1 0))))) noInputs
  let w457 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w127) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w392) (.const (BitVec.ofNat 1 0))))) noInputs
  let w458 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w128) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w393) (.const (BitVec.ofNat 1 0))))) noInputs
  let w459 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w129) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w394) (.const (BitVec.ofNat 1 0))))) noInputs
  let w460 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w130) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w395) (.const (BitVec.ofNat 1 0))))) noInputs
  let w461 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w428) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w396) (.const (BitVec.ofNat 1 0))))) noInputs
  let w462 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w461) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w429) (.const (BitVec.ofNat 1 0))))) noInputs
  let w463 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w462) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w430) (.const (BitVec.ofNat 1 0))))) noInputs
  let w464 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w397) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w398) (.const (BitVec.ofNat 1 0))))) noInputs
  let w465 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w464) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w431) (.const (BitVec.ofNat 1 0))))) noInputs
  let w466 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w465) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w432) (.const (BitVec.ofNat 1 0))))) noInputs
  let w467 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w399) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w400) (.const (BitVec.ofNat 1 0))))) noInputs
  let w468 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w467) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w433) (.const (BitVec.ofNat 1 0))))) noInputs
  let w469 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w468) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w434) (.const (BitVec.ofNat 1 0))))) noInputs
  let w470 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w401) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w402) (.const (BitVec.ofNat 1 0))))) noInputs
  let w471 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w470) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w435) (.const (BitVec.ofNat 1 0))))) noInputs
  let w472 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w471) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w436) (.const (BitVec.ofNat 1 0))))) noInputs
  let w473 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w403) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w404) (.const (BitVec.ofNat 1 0))))) noInputs
  let w474 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w473) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w437) (.const (BitVec.ofNat 1 0))))) noInputs
  let w475 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w474) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w438) (.const (BitVec.ofNat 1 0))))) noInputs
  let w476 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w405) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w406) (.const (BitVec.ofNat 1 0))))) noInputs
  let w477 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w476) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w439) (.const (BitVec.ofNat 1 0))))) noInputs
  let w478 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w477) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w440) (.const (BitVec.ofNat 1 0))))) noInputs
  let w479 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w407) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w408) (.const (BitVec.ofNat 1 0))))) noInputs
  let w480 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w479) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w441) (.const (BitVec.ofNat 1 0))))) noInputs
  let w481 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w480) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w442) (.const (BitVec.ofNat 1 0))))) noInputs
  let w482 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w409) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w410) (.const (BitVec.ofNat 1 0))))) noInputs
  let w483 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w482) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w443) (.const (BitVec.ofNat 1 0))))) noInputs
  let w484 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w483) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w444) (.const (BitVec.ofNat 1 0))))) noInputs
  let w485 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w411) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w412) (.const (BitVec.ofNat 1 0))))) noInputs
  let w486 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w485) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w445) (.const (BitVec.ofNat 1 0))))) noInputs
  let w487 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w486) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w446) (.const (BitVec.ofNat 1 0))))) noInputs
  let w488 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w413) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w414) (.const (BitVec.ofNat 1 0))))) noInputs
  let w489 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w488) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w447) (.const (BitVec.ofNat 1 0))))) noInputs
  let w490 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w489) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w448) (.const (BitVec.ofNat 1 0))))) noInputs
  let w491 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w415) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w416) (.const (BitVec.ofNat 1 0))))) noInputs
  let w492 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w491) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w449) (.const (BitVec.ofNat 1 0))))) noInputs
  let w493 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w492) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w450) (.const (BitVec.ofNat 1 0))))) noInputs
  let w494 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w417) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w418) (.const (BitVec.ofNat 1 0))))) noInputs
  let w495 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w494) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w451) (.const (BitVec.ofNat 1 0))))) noInputs
  let w496 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w495) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w452) (.const (BitVec.ofNat 1 0))))) noInputs
  let w497 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w420) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w421) (.const (BitVec.ofNat 1 0))))) noInputs
  let w498 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w497) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w453) (.const (BitVec.ofNat 1 0))))) noInputs
  let w499 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w498) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w454) (.const (BitVec.ofNat 1 0))))) noInputs
  let w500 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w422) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w423) (.const (BitVec.ofNat 1 0))))) noInputs
  let w501 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w500) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w455) (.const (BitVec.ofNat 1 0))))) noInputs
  let w502 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w501) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w456) (.const (BitVec.ofNat 1 0))))) noInputs
  let w503 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w424) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w425) (.const (BitVec.ofNat 1 0))))) noInputs
  let w504 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w503) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w457) (.const (BitVec.ofNat 1 0))))) noInputs
  let w505 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w504) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w458) (.const (BitVec.ofNat 1 0))))) noInputs
  let w506 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w426) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w427) (.const (BitVec.ofNat 1 0))))) noInputs
  let w507 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w506) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w459) (.const (BitVec.ofNat 1 0))))) noInputs
  let w508 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w507) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w460) (.const (BitVec.ofNat 1 0))))) noInputs
  let w509 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w295) (.const w263)) noInputs
  let w510 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w264) (.const w265)) noInputs
  let w511 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w266) (.const w267)) noInputs
  let w512 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w268) (.const w269)) noInputs
  let w513 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w270) (.const w271)) noInputs
  let w514 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w272) (.const w273)) noInputs
  let w515 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w274) (.const w275)) noInputs
  let w516 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w276) (.const w277)) noInputs
  let w517 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w278) (.const w279)) noInputs
  let w518 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w280) (.const w281)) noInputs
  let w519 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w282) (.const w283)) noInputs
  let w520 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w284) (.const w285)) noInputs
  let w521 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w287) (.const w288)) noInputs
  let w522 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w289) (.const w290)) noInputs
  let w523 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w291) (.const w292)) noInputs
  let w524 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w293) (.const w294)) noInputs
  let w525 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w330) (.const (BitVec.ofNat 32 15))) noInputs
  let w526 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w331) (.const (BitVec.ofNat 32 15))) noInputs
  let w527 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w332) (.const (BitVec.ofNat 32 15))) noInputs
  let w528 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w333) (.const (BitVec.ofNat 32 15))) noInputs
  let w529 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w334) (.const (BitVec.ofNat 32 15))) noInputs
  let w530 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w335) (.const (BitVec.ofNat 32 15))) noInputs
  let w531 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w336) (.const (BitVec.ofNat 32 15))) noInputs
  let w532 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w337) (.const (BitVec.ofNat 32 15))) noInputs
  let w533 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w338) (.const (BitVec.ofNat 32 15))) noInputs
  let w534 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w339) (.const (BitVec.ofNat 32 15))) noInputs
  let w535 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w340) (.const (BitVec.ofNat 32 15))) noInputs
  let w536 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w341) (.const (BitVec.ofNat 32 15))) noInputs
  let w537 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w342) (.const (BitVec.ofNat 32 15))) noInputs
  let w538 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w343) (.const (BitVec.ofNat 32 15))) noInputs
  let w539 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w344) (.const (BitVec.ofNat 32 15))) noInputs
  let w540 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w345) (.const (BitVec.ofNat 32 15))) noInputs
  let w541 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w346) (.const (BitVec.ofNat 32 15))) noInputs
  let w542 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w347) (.const (BitVec.ofNat 32 15))) noInputs
  let w543 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w348) (.const (BitVec.ofNat 32 15))) noInputs
  let w544 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w349) (.const (BitVec.ofNat 32 15))) noInputs
  let w545 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w350) (.const (BitVec.ofNat 32 15))) noInputs
  let w546 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w351) (.const (BitVec.ofNat 32 15))) noInputs
  let w547 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w352) (.const (BitVec.ofNat 32 15))) noInputs
  let w548 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w353) (.const (BitVec.ofNat 32 15))) noInputs
  let w549 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w354) (.const (BitVec.ofNat 32 15))) noInputs
  let w550 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w355) (.const (BitVec.ofNat 32 15))) noInputs
  let w551 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w356) (.const (BitVec.ofNat 32 15))) noInputs
  let w552 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w357) (.const (BitVec.ofNat 32 15))) noInputs
  let w553 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w358) (.const (BitVec.ofNat 32 15))) noInputs
  let w554 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w359) (.const (BitVec.ofNat 32 15))) noInputs
  let w555 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w360) (.const (BitVec.ofNat 32 15))) noInputs
  let w556 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w361) (.const (BitVec.ofNat 32 15))) noInputs
  let w557 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w362) (.const (BitVec.ofNat 32 15))) noInputs
  let w558 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w363) (.const (BitVec.ofNat 32 236)) (.const w548)) noInputs
  let w559 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w463) (.const (BitVec.ofNat 32 1)) (.const w297)) noInputs
  let w560 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w466) (.const (BitVec.ofNat 32 1)) (.const w299)) noInputs
  let w561 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w469) (.const (BitVec.ofNat 32 1)) (.const w301)) noInputs
  let w562 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w472) (.const (BitVec.ofNat 32 1)) (.const w303)) noInputs
  let w563 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w475) (.const (BitVec.ofNat 32 1)) (.const w305)) noInputs
  let w564 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w478) (.const (BitVec.ofNat 32 1)) (.const w307)) noInputs
  let w565 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w481) (.const (BitVec.ofNat 32 1)) (.const w309)) noInputs
  let w566 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w484) (.const (BitVec.ofNat 32 1)) (.const w311)) noInputs
  let w567 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w487) (.const (BitVec.ofNat 32 1)) (.const w313)) noInputs
  let w568 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w490) (.const (BitVec.ofNat 32 1)) (.const w315)) noInputs
  let w569 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w493) (.const (BitVec.ofNat 32 1)) (.const w317)) noInputs
  let w570 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w496) (.const (BitVec.ofNat 32 1)) (.const w319)) noInputs
  let w571 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w419) (.const (BitVec.ofNat 32 1)) (.const w321)) noInputs
  let w572 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w499) (.const (BitVec.ofNat 32 1)) (.const w323)) noInputs
  let w573 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w502) (.const (BitVec.ofNat 32 1)) (.const w325)) noInputs
  let w574 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w505) (.const (BitVec.ofNat 32 1)) (.const w327)) noInputs
  let w575 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w508) (.const (BitVec.ofNat 32 1)) (.const w329)) noInputs
  let w576 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w557) (.const w525)) noInputs
  let w577 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w526) (.const w527)) noInputs
  let w578 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w528) (.const w529)) noInputs
  let w579 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w530) (.const w531)) noInputs
  let w580 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w532) (.const w533)) noInputs
  let w581 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w534) (.const w535)) noInputs
  let w582 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w536) (.const w537)) noInputs
  let w583 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w538) (.const w539)) noInputs
  let w584 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w540) (.const w541)) noInputs
  let w585 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w542) (.const w543)) noInputs
  let w586 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w544) (.const w545)) noInputs
  let w587 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w546) (.const w547)) noInputs
  let w588 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w549) (.const w550)) noInputs
  let w589 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w551) (.const w552)) noInputs
  let w590 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w553) (.const w554)) noInputs
  let w591 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w555) (.const w556)) noInputs
  let w592 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w509) (.const (BitVec.ofNat 32 0))))) noInputs
  let w593 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w510) (.const (BitVec.ofNat 32 0))))) noInputs
  let w594 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w511) (.const (BitVec.ofNat 32 0))))) noInputs
  let w595 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w512) (.const (BitVec.ofNat 32 0))))) noInputs
  let w596 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w513) (.const (BitVec.ofNat 32 0))))) noInputs
  let w597 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w514) (.const (BitVec.ofNat 32 0))))) noInputs
  let w598 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w515) (.const (BitVec.ofNat 32 0))))) noInputs
  let w599 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w516) (.const (BitVec.ofNat 32 0))))) noInputs
  let w600 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w517) (.const (BitVec.ofNat 32 0))))) noInputs
  let w601 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w518) (.const (BitVec.ofNat 32 0))))) noInputs
  let w602 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w519) (.const (BitVec.ofNat 32 0))))) noInputs
  let w603 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w520) (.const (BitVec.ofNat 32 0))))) noInputs
  let w604 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w521) (.const (BitVec.ofNat 32 0))))) noInputs
  let w605 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w522) (.const (BitVec.ofNat 32 0))))) noInputs
  let w606 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w523) (.const (BitVec.ofNat 32 0))))) noInputs
  let w607 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w524) (.const (BitVec.ofNat 32 0))))) noInputs
  let w608 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w571) (.const w572)) noInputs
  let w609 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w608) (.const w573)) noInputs
  let w610 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w609) (.const w574)) noInputs
  let w611 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w610) (.const w575)) noInputs
  let w612 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w611) (.const w559)) noInputs
  let w613 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w612) (.const w560)) noInputs
  let w614 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w613) (.const w561)) noInputs
  let w615 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w614) (.const w562)) noInputs
  let w616 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w615) (.const w563)) noInputs
  let w617 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w616) (.const w564)) noInputs
  let w618 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w617) (.const w565)) noInputs
  let w619 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w618) (.const w566)) noInputs
  let w620 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w619) (.const w567)) noInputs
  let w621 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w620) (.const w568)) noInputs
  let w622 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w621) (.const w569)) noInputs
  let w623 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w622) (.const w570)) noInputs
  let w624 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w576) (.const (BitVec.ofNat 32 256))) noInputs
  let w625 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w577) (.const (BitVec.ofNat 32 256))) noInputs
  let w626 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w578) (.const (BitVec.ofNat 32 256))) noInputs
  let w627 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w579) (.const (BitVec.ofNat 32 256))) noInputs
  let w628 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w580) (.const (BitVec.ofNat 32 256))) noInputs
  let w629 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w581) (.const (BitVec.ofNat 32 256))) noInputs
  let w630 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w582) (.const (BitVec.ofNat 32 256))) noInputs
  let w631 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w583) (.const (BitVec.ofNat 32 256))) noInputs
  let w632 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w584) (.const (BitVec.ofNat 32 256))) noInputs
  let w633 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w585) (.const (BitVec.ofNat 32 256))) noInputs
  let w634 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w586) (.const (BitVec.ofNat 32 256))) noInputs
  let w635 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w587) (.const (BitVec.ofNat 32 256))) noInputs
  let w636 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w588) (.const (BitVec.ofNat 32 256))) noInputs
  let w637 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w589) (.const (BitVec.ofNat 32 256))) noInputs
  let w638 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w590) (.const (BitVec.ofNat 32 256))) noInputs
  let w639 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w591) (.const (BitVec.ofNat 32 256))) noInputs
  let w640 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w592) (.const (BitVec.ofNat 32 236)) (.const w624)) noInputs
  let w641 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w593) (.const (BitVec.ofNat 32 236)) (.const w625)) noInputs
  let w642 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w594) (.const (BitVec.ofNat 32 236)) (.const w626)) noInputs
  let w643 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w595) (.const (BitVec.ofNat 32 236)) (.const w627)) noInputs
  let w644 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w596) (.const (BitVec.ofNat 32 236)) (.const w628)) noInputs
  let w645 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w597) (.const (BitVec.ofNat 32 236)) (.const w629)) noInputs
  let w646 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w598) (.const (BitVec.ofNat 32 236)) (.const w630)) noInputs
  let w647 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w599) (.const (BitVec.ofNat 32 236)) (.const w631)) noInputs
  let w648 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w600) (.const (BitVec.ofNat 32 236)) (.const w632)) noInputs
  let w649 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w601) (.const (BitVec.ofNat 32 236)) (.const w633)) noInputs
  let w650 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w602) (.const (BitVec.ofNat 32 236)) (.const w634)) noInputs
  let w651 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w603) (.const (BitVec.ofNat 32 236)) (.const w635)) noInputs
  let w652 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w604) (.const (BitVec.ofNat 32 236)) (.const w636)) noInputs
  let w653 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w605) (.const (BitVec.ofNat 32 236)) (.const w637)) noInputs
  let w654 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w606) (.const (BitVec.ofNat 32 236)) (.const w638)) noInputs
  let w655 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w607) (.const (BitVec.ofNat 32 236)) (.const w639)) noInputs
  let w656 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w558) (.const w652)) noInputs
  let w657 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w656) (.const w652) (.const w558)) noInputs
  let w658 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w657) (.const w653)) noInputs
  let w659 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w658) (.const w653) (.const w657)) noInputs
  let w660 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w659) (.const w654)) noInputs
  let w661 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w660) (.const w654) (.const w659)) noInputs
  let w662 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w661) (.const w655)) noInputs
  let w663 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w662) (.const w655) (.const w661)) noInputs
  let w664 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w663) (.const w640)) noInputs
  let w665 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w664) (.const w640) (.const w663)) noInputs
  let w666 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w665) (.const w641)) noInputs
  let w667 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w666) (.const w641) (.const w665)) noInputs
  let w668 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w667) (.const w642)) noInputs
  let w669 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w668) (.const w642) (.const w667)) noInputs
  let w670 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w669) (.const w643)) noInputs
  let w671 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w670) (.const w643) (.const w669)) noInputs
  let w672 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w671) (.const w644)) noInputs
  let w673 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w672) (.const w644) (.const w671)) noInputs
  let w674 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w673) (.const w645)) noInputs
  let w675 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w674) (.const w645) (.const w673)) noInputs
  let w676 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w675) (.const w646)) noInputs
  let w677 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w676) (.const w646) (.const w675)) noInputs
  let w678 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w677) (.const w647)) noInputs
  let w679 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w678) (.const w647) (.const w677)) noInputs
  let w680 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w679) (.const w648)) noInputs
  let w681 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w680) (.const w648) (.const w679)) noInputs
  let w682 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w681) (.const w649)) noInputs
  let w683 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w682) (.const w649) (.const w681)) noInputs
  let w684 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w683) (.const w650)) noInputs
  let w685 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w684) (.const w650) (.const w683)) noInputs
  let w686 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w685) (.const w651)) noInputs
  let w687 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w686) (.const w651) (.const w685)) noInputs
  ⟨_root_.LeanRTL.eval (.const w687) noInputs, _root_.LeanRTL.eval (.const w623) noInputs⟩

def sum (x0 : BitVec 67) (x1 : BitVec 67) (x2 : BitVec 67) (x3 : BitVec 67) (x4 : BitVec 67) (x5 : BitVec 67) (x6 : BitVec 67) (x7 : BitVec 67) (x8 : BitVec 67) (x9 : BitVec 67) (x10 : BitVec 67) (x11 : BitVec 67) (x12 : BitVec 67) (x13 : BitVec 67) (x14 : BitVec 67) (x15 : BitVec 67) (x16 : BitVec 67) (x17 : BitVec 32) : BitVec 32 :=
  let w0 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x5))) noInputs
  let w1 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x6))) noInputs
  let w2 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x7))) noInputs
  let w3 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x8))) noInputs
  let w4 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x9))) noInputs
  let w5 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x10))) noInputs
  let w6 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x11))) noInputs
  let w7 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x12))) noInputs
  let w8 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x13))) noInputs
  let w9 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x14))) noInputs
  let w10 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x15))) noInputs
  let w11 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x16))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x0))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x2))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x3))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const x17) (.slice 3 32 (.const x4))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x5)) (.const w0)) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x6)) (.const w1)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x7)) (.const w2)) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x8)) (.const w3)) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x9)) (.const w4)) noInputs
  let w22 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x10)) (.const w5)) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x11)) (.const w6)) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x12)) (.const w7)) noInputs
  let w25 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x13)) (.const w8)) noInputs
  let w26 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x14)) (.const w9)) noInputs
  let w27 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x15)) (.const w10)) noInputs
  let w28 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x16)) (.const w11)) noInputs
  let w29 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x0)) (.const w12)) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x1)) (.const w13)) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x2)) (.const w14)) noInputs
  let w32 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x3)) (.const w15)) noInputs
  let w33 : BitVec 32 := _root_.LeanRTL.eval (.shr (.slice 35 32 (.const x4)) (.const w16)) noInputs
  let w34 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w17)) noInputs
  let w35 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w18)) noInputs
  let w36 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w19)) noInputs
  let w37 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w20)) noInputs
  let w38 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w21)) noInputs
  let w39 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w22)) noInputs
  let w40 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w23)) noInputs
  let w41 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w24)) noInputs
  let w42 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w25)) noInputs
  let w43 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w26)) noInputs
  let w44 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w27)) noInputs
  let w45 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w28)) noInputs
  let w46 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w29)) noInputs
  let w47 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w30)) noInputs
  let w48 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w31)) noInputs
  let w49 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w32)) noInputs
  let w50 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const (BitVec.ofNat 32 0)) (.const w33)) noInputs
  let w51 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x5)) (.const w34) (.const w17)) noInputs
  let w52 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x6)) (.const w35) (.const w18)) noInputs
  let w53 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x7)) (.const w36) (.const w19)) noInputs
  let w54 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x8)) (.const w37) (.const w20)) noInputs
  let w55 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x9)) (.const w38) (.const w21)) noInputs
  let w56 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x10)) (.const w39) (.const w22)) noInputs
  let w57 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x11)) (.const w40) (.const w23)) noInputs
  let w58 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x12)) (.const w41) (.const w24)) noInputs
  let w59 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x13)) (.const w42) (.const w25)) noInputs
  let w60 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x14)) (.const w43) (.const w26)) noInputs
  let w61 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x15)) (.const w44) (.const w27)) noInputs
  let w62 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x16)) (.const w45) (.const w28)) noInputs
  let w63 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x0)) (.const w46) (.const w29)) noInputs
  let w64 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x1)) (.const w47) (.const w30)) noInputs
  let w65 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x2)) (.const w48) (.const w31)) noInputs
  let w66 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x3)) (.const w49) (.const w32)) noInputs
  let w67 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 2 1 (.const x4)) (.const w50) (.const w33)) noInputs
  let w68 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w63) (.const w64)) noInputs
  let w69 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w68) (.const w65)) noInputs
  let w70 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w69) (.const w66)) noInputs
  let w71 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w70) (.const w67)) noInputs
  let w72 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w71) (.const w51)) noInputs
  let w73 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w72) (.const w52)) noInputs
  let w74 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w73) (.const w53)) noInputs
  let w75 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w74) (.const w54)) noInputs
  let w76 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w75) (.const w55)) noInputs
  let w77 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w76) (.const w56)) noInputs
  let w78 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w77) (.const w57)) noInputs
  let w79 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w78) (.const w58)) noInputs
  let w80 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w79) (.const w59)) noInputs
  let w81 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w80) (.const w60)) noInputs
  let w82 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w81) (.const w61)) noInputs
  let w83 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w82) (.const w62)) noInputs
  _root_.LeanRTL.eval (.const w83) noInputs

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
  let w28 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w27) (.const (BitVec.ofNat 32 13))) noInputs
  let w29 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w28) (.const (BitVec.ofNat 32 242))) noInputs
  let w30 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w29) (.const (BitVec.ofNat 32 242)) (.const w28)) noInputs
  let w31 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w30) (.const (BitVec.ofNat 32 13))) noInputs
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
  ⟨Raw.carry c, [Raw.product0 a b, Raw.product1 a b, Raw.product2 a b, Raw.product3 a b, Raw.product4 a b, Raw.product5 a b, Raw.product6 a b, Raw.product7 a b, Raw.product8 a b, Raw.product9 a b, Raw.product10 a b, Raw.product11 a b, Raw.product12 a b, Raw.product13 a b, Raw.product14 a b, Raw.product15 a b], summary.1, summary.2⟩

def accumulate (s : Prepared) : Accumulated :=
  let p := fun i => s.products[i]?.getD 0
  ⟨Raw.sum s.carry (p 0) (p 1) (p 2) (p 3) (p 4) (p 5) (p 6) (p 7) (p 8) (p 9) (p 10) (p 11) (p 12) (p 13) (p 14) (p 15) s.emax,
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

def rowVec (a : A shape 8) (i : Nat) : BitVec 256 :=
  let (r, _, _) := RTLGeometry.CellAt cells i
  getLane 256 r a

def colVec (b : B shape 8) (i : Nat) : BitVec 256 :=
  let (_, s, _) := RTLGeometry.CellAt cells i
  pack 8 32 (fun j => getLane 8 (j * shape.n + s) b)

def cellC (c : Tile shape 16) (i : Nat) : BitVec 16 :=
  let (_, _, ci) := RTLGeometry.CellAt cells i
  getLane 16 ci c

def prepareTile0 (a : A shape 8) (b : B shape 8) (c : Tile shape 16) (i : Nat) : Prepared :=
  prepare ((rowVec a i).extractLsb' 0 128) ((colVec b i).extractLsb' 0 128) (cellC c i)

def skewTileA0 (a : A shape 8) (i : Nat) : BitVec 128 := Raw.skewA0 (rowVec a i)
def skewTileA1 (s : Nat → BitVec 128) (i : Nat) : BitVec 128 := Raw.skewA1 (s i)
def skewTileA2 (s : Nat → BitVec 128) (i : Nat) : BitVec 128 := Raw.skewA2 (s i)

def skewTileB0 (b : B shape 8) (i : Nat) : BitVec 128 := Raw.skewB0 (colVec b i)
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
  a_q : A shape 8
  b_q : B shape 8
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

end TensorCore.AdaLovelace.qmma_16832_f16_e5m2_e5m2.CycleRTL
