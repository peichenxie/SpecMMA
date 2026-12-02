import LeanRTL.Core.Semantics
import TensorCore.Arithmetic.T_FDPA
import TensorCore.AdaLovelace.QMMA_16832_F16_E4M3_E4M3.seq.spec

namespace TensorCore.AdaLovelace.qmma_16832_f16_e4m3_e4m3.CycleRTL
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
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 0 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 0 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 7 1 (.const x0)) (.slice 7 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 0 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 0 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 0 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 0 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product1 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 8 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 8 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 15 1 (.const x0)) (.slice 15 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 8 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 8 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 8 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 8 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product2 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 16 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 16 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 23 1 (.const x0)) (.slice 23 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 16 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 16 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 16 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 16 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product3 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 24 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 24 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 31 1 (.const x0)) (.slice 31 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 24 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 24 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 24 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 24 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product4 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 32 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 32 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x1)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x0)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 39 1 (.const x0)) (.slice 39 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 32 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 32 3 (.const x1)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 32 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 32 3 (.const x0)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w15) (.const w14)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w20) (.const w19)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product5 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 40 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 40 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 47 1 (.const x0)) (.slice 47 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 40 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 40 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 40 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 40 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product6 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 48 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 48 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 55 1 (.const x0)) (.slice 55 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 48 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 48 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 48 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 48 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product7 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 56 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 56 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 63 1 (.const x0)) (.slice 63 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 56 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 56 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 56 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 56 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product8 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 64 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 64 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 71 1 (.const x0)) (.slice 71 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 64 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 64 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 64 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 64 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product9 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 72 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 72 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 79 1 (.const x0)) (.slice 79 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 72 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 72 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 72 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 72 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product10 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 80 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 80 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 87 1 (.const x0)) (.slice 87 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 80 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 80 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 80 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 80 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product11 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 88 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 88 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 95 1 (.const x0)) (.slice 95 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 88 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 88 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 88 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 88 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product12 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 96 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 96 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 103 1 (.const x0)) (.slice 103 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 96 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 96 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 96 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 96 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product13 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 104 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 104 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 111 1 (.const x0)) (.slice 111 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 104 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 104 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 104 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 104 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product14 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 112 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 112 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 119 1 (.const x0)) (.slice 119 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 112 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 112 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 112 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 112 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def product15 (x0 : BitVec 128) (x1 : BitVec 128) : BitVec 67 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 120 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 120 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w0) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w4) (.const (BitVec.ofNat 1 0))))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w1) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w5) (.const (BitVec.ofNat 1 0))))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w6) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w7) (.const (BitVec.ofNat 1 0))))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x0)))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x1)))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (.slice 127 1 (.const x0)) (.slice 127 1 (.const x1)))) noInputs
  let w12 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w9) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w13 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w10) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w14 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w2) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 120 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 120 3 (.const x0)))) noInputs
  let w15 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w3) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 120 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 120 3 (.const x1)))) noInputs
  let w16 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w12) (.const (BitVec.ofNat 32 256))) noInputs
  let w17 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w13) (.const (BitVec.ofNat 32 256))) noInputs
  let w18 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w14) (.const w15)) noInputs
  let w19 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w16) (.const (BitVec.ofNat 32 7))) noInputs
  let w20 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w17) (.const (BitVec.ofNat 32 7))) noInputs
  let w21 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w19) (.const w20)) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w18) (.const (BitVec.ofNat 32 0))))) noInputs
  let w23 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w21) (.const (BitVec.ofNat 32 256))) noInputs
  let w24 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w22) (.const (BitVec.ofNat 32 236)) (.const w23)) noInputs
  _root_.LeanRTL.eval (@_root_.LeanRTL.Expr.concat 25 42 (.slice 0 25 (.const w18)) (@_root_.LeanRTL.Expr.concat 7 35 (.const (BitVec.ofNat 7 0)) (@_root_.LeanRTL.Expr.concat 32 3 (.const w24) (@_root_.LeanRTL.Expr.concat 1 2 (.const w11) (@_root_.LeanRTL.Expr.concat 1 1 (.const w8) (.const (BitVec.ofNat 1 0))))))) noInputs

def summary (x0 : BitVec 128) (x1 : BitVec 128) (x2 : BitVec 16) : BitVec 32 × BitVec 32 :=
  let w0 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w1 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w2 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w3 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w4 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w5 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w6 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w7 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w8 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w9 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w10 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w11 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w12 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w13 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w14 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w15 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w16 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w17 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w18 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w19 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w20 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w21 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w22 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w23 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x2))) (.const (BitVec.ofNat 32 31))) noInputs
  let w24 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w25 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w26 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w27 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w28 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w29 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w30 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w31 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x1))) (.const (BitVec.ofNat 32 15))) noInputs
  let w32 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x0))) (.const (BitVec.ofNat 32 15))) noInputs
  let w33 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w34 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w35 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w36 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w37 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w38 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w39 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w40 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w41 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w42 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w43 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w44 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w45 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w46 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w47 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w48 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w49 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w50 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w51 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w52 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w53 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w54 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w55 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w56 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x2))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w57 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w58 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w59 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w60 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w61 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w62 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w63 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w64 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x1))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w65 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x0))) (.const (BitVec.ofNat 32 0))))) noInputs
  let w66 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 32 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w67 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 40 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w68 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 40 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w69 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 48 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w70 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 48 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w71 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 56 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w72 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 56 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w73 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 64 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w74 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 64 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w75 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 72 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w76 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 72 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w77 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 80 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w78 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 80 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w79 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 88 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w80 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 88 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w81 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 96 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w82 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 96 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w83 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 104 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w84 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 104 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w85 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 112 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w86 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 112 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w87 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 120 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w88 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 120 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w89 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 0 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w90 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 0 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w91 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 8 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w92 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 8 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w93 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 16 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w94 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 16 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w95 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 24 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w96 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 24 3 (.const x1))) (.const (BitVec.ofNat 32 7))) noInputs
  let w97 : BitVec 1 := _root_.LeanRTL.eval (.eq (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 32 3 (.const x0))) (.const (BitVec.ofNat 32 7))) noInputs
  let w98 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x2))) (.const (BitVec.ofNat 32 0))))) noInputs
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
  let w122 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w24) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w89) (.const (BitVec.ofNat 1 0))))) noInputs
  let w123 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w25) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w90) (.const (BitVec.ofNat 1 0))))) noInputs
  let w124 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w26) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w91) (.const (BitVec.ofNat 1 0))))) noInputs
  let w125 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w27) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w92) (.const (BitVec.ofNat 1 0))))) noInputs
  let w126 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w28) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w93) (.const (BitVec.ofNat 1 0))))) noInputs
  let w127 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w29) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w94) (.const (BitVec.ofNat 1 0))))) noInputs
  let w128 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w30) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w95) (.const (BitVec.ofNat 1 0))))) noInputs
  let w129 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w31) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w96) (.const (BitVec.ofNat 1 0))))) noInputs
  let w130 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w32) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w97) (.const (BitVec.ofNat 1 0))))) noInputs
  let w131 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w98) (.const (BitVec.ofNat 1 0))))) noInputs
  let w132 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w130) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w99) (.const (BitVec.ofNat 1 0))))) noInputs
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
  let w144 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w122) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w123) (.const (BitVec.ofNat 1 0))))) noInputs
  let w145 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w124) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w125) (.const (BitVec.ofNat 1 0))))) noInputs
  let w146 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w126) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w127) (.const (BitVec.ofNat 1 0))))) noInputs
  let w147 : BitVec 1 := _root_.LeanRTL.eval (.or (.not (.eq (.const w128) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w129) (.const (BitVec.ofNat 1 0))))) noInputs
  let w148 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x1)))) noInputs
  let w149 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x0)))) noInputs
  let w150 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x1)))) noInputs
  let w151 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x0)))) noInputs
  let w152 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x1)))) noInputs
  let w153 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x0)))) noInputs
  let w154 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x1)))) noInputs
  let w155 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x0)))) noInputs
  let w156 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x1)))) noInputs
  let w157 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x0)))) noInputs
  let w158 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x1)))) noInputs
  let w159 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x0)))) noInputs
  let w160 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x1)))) noInputs
  let w161 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x0)))) noInputs
  let w162 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x1)))) noInputs
  let w163 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x0)))) noInputs
  let w164 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x1)))) noInputs
  let w165 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x0)))) noInputs
  let w166 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x1)))) noInputs
  let w167 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x0)))) noInputs
  let w168 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x1)))) noInputs
  let w169 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x0)))) noInputs
  let w170 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x1)))) noInputs
  let w171 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x2)))) noInputs
  let w172 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x0)))) noInputs
  let w173 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x1)))) noInputs
  let w174 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x0)))) noInputs
  let w175 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x1)))) noInputs
  let w176 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x0)))) noInputs
  let w177 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x1)))) noInputs
  let w178 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x0)))) noInputs
  let w179 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x1)))) noInputs
  let w180 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const (BitVec.ofNat 32 1)) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x0)))) noInputs
  let w181 : BitVec 1 := _root_.LeanRTL.eval (.not (.eq (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x2))) (.const (BitVec.ofNat 32 0)))) noInputs
  let w182 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w148) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w183 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w149) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w184 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w150) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 43 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w185 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w151) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w186 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w152) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 51 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w187 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w153) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w188 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w154) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 59 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w189 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w155) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w190 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w156) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 67 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w191 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w157) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w192 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w158) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 75 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w193 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w159) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w194 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w160) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 83 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w195 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w161) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w196 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w162) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 91 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w197 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w163) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w198 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w164) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 99 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w199 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w165) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w200 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w166) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 107 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w201 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w167) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w202 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w168) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 115 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w203 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w169) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w204 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w170) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 123 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w205 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w171) (@_root_.LeanRTL.Expr.concat 27 5 (.const (BitVec.ofNat 27 0)) (.slice 10 5 (.const x2))) (.const (BitVec.ofNat 32 1))) noInputs
  let w206 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w172) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w207 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w173) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 3 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w208 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w174) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w209 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w175) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 11 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w210 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w176) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w211 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w177) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 19 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w212 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w178) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w213 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w179) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 27 4 (.const x1))) (.const (BitVec.ofNat 32 1))) noInputs
  let w214 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w180) (@_root_.LeanRTL.Expr.concat 28 4 (.const (BitVec.ofNat 28 0)) (.slice 35 4 (.const x0))) (.const (BitVec.ofNat 32 1))) noInputs
  let w215 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w33) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 32 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 32 3 (.const x1)))) noInputs
  let w216 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w34) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 40 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 40 3 (.const x0)))) noInputs
  let w217 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w35) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 40 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 40 3 (.const x1)))) noInputs
  let w218 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w36) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 48 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 48 3 (.const x0)))) noInputs
  let w219 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w37) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 48 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 48 3 (.const x1)))) noInputs
  let w220 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w38) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 56 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 56 3 (.const x0)))) noInputs
  let w221 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w39) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 56 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 56 3 (.const x1)))) noInputs
  let w222 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w40) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 64 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 64 3 (.const x0)))) noInputs
  let w223 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w41) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 64 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 64 3 (.const x1)))) noInputs
  let w224 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w42) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 72 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 72 3 (.const x0)))) noInputs
  let w225 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w43) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 72 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 72 3 (.const x1)))) noInputs
  let w226 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w44) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 80 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 80 3 (.const x0)))) noInputs
  let w227 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w45) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 80 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 80 3 (.const x1)))) noInputs
  let w228 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w46) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 88 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 88 3 (.const x0)))) noInputs
  let w229 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w47) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 88 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 88 3 (.const x1)))) noInputs
  let w230 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w48) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 96 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 96 3 (.const x0)))) noInputs
  let w231 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w49) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 96 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 96 3 (.const x1)))) noInputs
  let w232 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w50) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 104 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 104 3 (.const x0)))) noInputs
  let w233 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w51) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 104 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 104 3 (.const x1)))) noInputs
  let w234 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w52) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 112 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 112 3 (.const x0)))) noInputs
  let w235 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w53) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 112 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 112 3 (.const x1)))) noInputs
  let w236 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w54) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 120 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 120 3 (.const x0)))) noInputs
  let w237 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w55) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 120 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 120 3 (.const x1)))) noInputs
  let w238 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w56) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 0)) (.slice 0 10 (.const x2))) (@_root_.LeanRTL.Expr.concat 22 10 (.const (BitVec.ofNat 22 1)) (.slice 0 10 (.const x2)))) noInputs
  let w239 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w57) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 0 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 0 3 (.const x0)))) noInputs
  let w240 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w58) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 0 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 0 3 (.const x1)))) noInputs
  let w241 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w59) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 8 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 8 3 (.const x0)))) noInputs
  let w242 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w60) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 8 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 8 3 (.const x1)))) noInputs
  let w243 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w61) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 16 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 16 3 (.const x0)))) noInputs
  let w244 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w62) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 16 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 16 3 (.const x1)))) noInputs
  let w245 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w63) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 24 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 24 3 (.const x0)))) noInputs
  let w246 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w64) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 24 3 (.const x1))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 24 3 (.const x1)))) noInputs
  let w247 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w65) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 0)) (.slice 32 3 (.const x0))) (@_root_.LeanRTL.Expr.concat 29 3 (.const (BitVec.ofNat 29 1)) (.slice 32 3 (.const x0)))) noInputs
  let w248 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w132) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w249 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w133) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w250 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w134) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w251 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w135) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w252 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w136) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w253 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w137) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w254 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w138) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w255 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w139) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w256 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w140) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w257 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w141) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w258 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w142) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w259 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w143) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w260 : BitVec 32 := _root_.LeanRTL.eval (.mux (.slice 15 1 (.const x2)) (.const (BitVec.ofNat 32 4)) (.const (BitVec.ofNat 32 2))) noInputs
  let w261 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w131) (.const w260) (.const (BitVec.ofNat 32 0))) noInputs
  let w262 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w144) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w263 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w145) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w264 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w146) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w265 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w147) (.const (BitVec.ofNat 32 1)) (.const (BitVec.ofNat 32 0))) noInputs
  let w266 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w182) (.const (BitVec.ofNat 32 256))) noInputs
  let w267 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w183) (.const (BitVec.ofNat 32 256))) noInputs
  let w268 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w184) (.const (BitVec.ofNat 32 256))) noInputs
  let w269 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w185) (.const (BitVec.ofNat 32 256))) noInputs
  let w270 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w186) (.const (BitVec.ofNat 32 256))) noInputs
  let w271 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w187) (.const (BitVec.ofNat 32 256))) noInputs
  let w272 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w188) (.const (BitVec.ofNat 32 256))) noInputs
  let w273 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w189) (.const (BitVec.ofNat 32 256))) noInputs
  let w274 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w190) (.const (BitVec.ofNat 32 256))) noInputs
  let w275 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w191) (.const (BitVec.ofNat 32 256))) noInputs
  let w276 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w192) (.const (BitVec.ofNat 32 256))) noInputs
  let w277 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w193) (.const (BitVec.ofNat 32 256))) noInputs
  let w278 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w194) (.const (BitVec.ofNat 32 256))) noInputs
  let w279 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w195) (.const (BitVec.ofNat 32 256))) noInputs
  let w280 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w196) (.const (BitVec.ofNat 32 256))) noInputs
  let w281 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w197) (.const (BitVec.ofNat 32 256))) noInputs
  let w282 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w198) (.const (BitVec.ofNat 32 256))) noInputs
  let w283 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w199) (.const (BitVec.ofNat 32 256))) noInputs
  let w284 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w200) (.const (BitVec.ofNat 32 256))) noInputs
  let w285 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w201) (.const (BitVec.ofNat 32 256))) noInputs
  let w286 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w202) (.const (BitVec.ofNat 32 256))) noInputs
  let w287 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w203) (.const (BitVec.ofNat 32 256))) noInputs
  let w288 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w204) (.const (BitVec.ofNat 32 256))) noInputs
  let w289 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w205) (.const (BitVec.ofNat 32 256))) noInputs
  let w290 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w206) (.const (BitVec.ofNat 32 256))) noInputs
  let w291 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w207) (.const (BitVec.ofNat 32 256))) noInputs
  let w292 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w208) (.const (BitVec.ofNat 32 256))) noInputs
  let w293 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w209) (.const (BitVec.ofNat 32 256))) noInputs
  let w294 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w210) (.const (BitVec.ofNat 32 256))) noInputs
  let w295 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w211) (.const (BitVec.ofNat 32 256))) noInputs
  let w296 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w212) (.const (BitVec.ofNat 32 256))) noInputs
  let w297 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w213) (.const (BitVec.ofNat 32 256))) noInputs
  let w298 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w214) (.const (BitVec.ofNat 32 256))) noInputs
  let w299 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w238) (.const (BitVec.ofNat 32 0))))) noInputs
  let w300 : BitVec 1 := _root_.LeanRTL.eval (.and (.not (.eq (.const w23) (.const (BitVec.ofNat 1 0)))) (.not (.eq (.const w181) (.const (BitVec.ofNat 1 0))))) noInputs
  let w301 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w247) (.const w215)) noInputs
  let w302 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w216) (.const w217)) noInputs
  let w303 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w218) (.const w219)) noInputs
  let w304 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w220) (.const w221)) noInputs
  let w305 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w222) (.const w223)) noInputs
  let w306 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w224) (.const w225)) noInputs
  let w307 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w226) (.const w227)) noInputs
  let w308 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w228) (.const w229)) noInputs
  let w309 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w230) (.const w231)) noInputs
  let w310 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w232) (.const w233)) noInputs
  let w311 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w234) (.const w235)) noInputs
  let w312 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w236) (.const w237)) noInputs
  let w313 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w239) (.const w240)) noInputs
  let w314 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w241) (.const w242)) noInputs
  let w315 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w243) (.const w244)) noInputs
  let w316 : BitVec 32 := _root_.LeanRTL.eval (.mul (.const w245) (.const w246)) noInputs
  let w317 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w266) (.const (BitVec.ofNat 32 7))) noInputs
  let w318 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w267) (.const (BitVec.ofNat 32 7))) noInputs
  let w319 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w268) (.const (BitVec.ofNat 32 7))) noInputs
  let w320 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w269) (.const (BitVec.ofNat 32 7))) noInputs
  let w321 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w270) (.const (BitVec.ofNat 32 7))) noInputs
  let w322 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w271) (.const (BitVec.ofNat 32 7))) noInputs
  let w323 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w272) (.const (BitVec.ofNat 32 7))) noInputs
  let w324 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w273) (.const (BitVec.ofNat 32 7))) noInputs
  let w325 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w274) (.const (BitVec.ofNat 32 7))) noInputs
  let w326 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w275) (.const (BitVec.ofNat 32 7))) noInputs
  let w327 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w276) (.const (BitVec.ofNat 32 7))) noInputs
  let w328 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w277) (.const (BitVec.ofNat 32 7))) noInputs
  let w329 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w278) (.const (BitVec.ofNat 32 7))) noInputs
  let w330 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w279) (.const (BitVec.ofNat 32 7))) noInputs
  let w331 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w280) (.const (BitVec.ofNat 32 7))) noInputs
  let w332 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w281) (.const (BitVec.ofNat 32 7))) noInputs
  let w333 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w282) (.const (BitVec.ofNat 32 7))) noInputs
  let w334 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w283) (.const (BitVec.ofNat 32 7))) noInputs
  let w335 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w284) (.const (BitVec.ofNat 32 7))) noInputs
  let w336 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w285) (.const (BitVec.ofNat 32 7))) noInputs
  let w337 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w286) (.const (BitVec.ofNat 32 7))) noInputs
  let w338 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w287) (.const (BitVec.ofNat 32 7))) noInputs
  let w339 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w288) (.const (BitVec.ofNat 32 7))) noInputs
  let w340 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w289) (.const (BitVec.ofNat 32 15))) noInputs
  let w341 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w290) (.const (BitVec.ofNat 32 7))) noInputs
  let w342 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w291) (.const (BitVec.ofNat 32 7))) noInputs
  let w343 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w292) (.const (BitVec.ofNat 32 7))) noInputs
  let w344 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w293) (.const (BitVec.ofNat 32 7))) noInputs
  let w345 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w294) (.const (BitVec.ofNat 32 7))) noInputs
  let w346 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w295) (.const (BitVec.ofNat 32 7))) noInputs
  let w347 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w296) (.const (BitVec.ofNat 32 7))) noInputs
  let w348 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w297) (.const (BitVec.ofNat 32 7))) noInputs
  let w349 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w298) (.const (BitVec.ofNat 32 7))) noInputs
  let w350 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w299) (.const (BitVec.ofNat 32 236)) (.const w340)) noInputs
  let w351 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w300) (.const (BitVec.ofNat 32 1)) (.const w261)) noInputs
  let w352 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w349) (.const w317)) noInputs
  let w353 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w318) (.const w319)) noInputs
  let w354 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w320) (.const w321)) noInputs
  let w355 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w322) (.const w323)) noInputs
  let w356 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w324) (.const w325)) noInputs
  let w357 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w326) (.const w327)) noInputs
  let w358 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w328) (.const w329)) noInputs
  let w359 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w330) (.const w331)) noInputs
  let w360 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w332) (.const w333)) noInputs
  let w361 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w334) (.const w335)) noInputs
  let w362 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w336) (.const w337)) noInputs
  let w363 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w338) (.const w339)) noInputs
  let w364 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w341) (.const w342)) noInputs
  let w365 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w343) (.const w344)) noInputs
  let w366 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w345) (.const w346)) noInputs
  let w367 : BitVec 32 := _root_.LeanRTL.eval (.add (.const w347) (.const w348)) noInputs
  let w368 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w301) (.const (BitVec.ofNat 32 0))))) noInputs
  let w369 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w302) (.const (BitVec.ofNat 32 0))))) noInputs
  let w370 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w303) (.const (BitVec.ofNat 32 0))))) noInputs
  let w371 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w304) (.const (BitVec.ofNat 32 0))))) noInputs
  let w372 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w305) (.const (BitVec.ofNat 32 0))))) noInputs
  let w373 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w306) (.const (BitVec.ofNat 32 0))))) noInputs
  let w374 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w307) (.const (BitVec.ofNat 32 0))))) noInputs
  let w375 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w308) (.const (BitVec.ofNat 32 0))))) noInputs
  let w376 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w309) (.const (BitVec.ofNat 32 0))))) noInputs
  let w377 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w310) (.const (BitVec.ofNat 32 0))))) noInputs
  let w378 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w311) (.const (BitVec.ofNat 32 0))))) noInputs
  let w379 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w312) (.const (BitVec.ofNat 32 0))))) noInputs
  let w380 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w313) (.const (BitVec.ofNat 32 0))))) noInputs
  let w381 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w314) (.const (BitVec.ofNat 32 0))))) noInputs
  let w382 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w315) (.const (BitVec.ofNat 32 0))))) noInputs
  let w383 : BitVec 1 := _root_.LeanRTL.eval (.not (.not (.eq (.const w316) (.const (BitVec.ofNat 32 0))))) noInputs
  let w384 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w351) (.const w262)) noInputs
  let w385 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w384) (.const w263)) noInputs
  let w386 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w385) (.const w264)) noInputs
  let w387 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w386) (.const w265)) noInputs
  let w388 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w387) (.const w248)) noInputs
  let w389 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w388) (.const w249)) noInputs
  let w390 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w389) (.const w250)) noInputs
  let w391 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w390) (.const w251)) noInputs
  let w392 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w391) (.const w252)) noInputs
  let w393 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w392) (.const w253)) noInputs
  let w394 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w393) (.const w254)) noInputs
  let w395 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w394) (.const w255)) noInputs
  let w396 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w395) (.const w256)) noInputs
  let w397 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w396) (.const w257)) noInputs
  let w398 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w397) (.const w258)) noInputs
  let w399 : BitVec 32 := _root_.LeanRTL.eval (.or (.const w398) (.const w259)) noInputs
  let w400 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w352) (.const (BitVec.ofNat 32 256))) noInputs
  let w401 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w353) (.const (BitVec.ofNat 32 256))) noInputs
  let w402 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w354) (.const (BitVec.ofNat 32 256))) noInputs
  let w403 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w355) (.const (BitVec.ofNat 32 256))) noInputs
  let w404 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w356) (.const (BitVec.ofNat 32 256))) noInputs
  let w405 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w357) (.const (BitVec.ofNat 32 256))) noInputs
  let w406 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w358) (.const (BitVec.ofNat 32 256))) noInputs
  let w407 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w359) (.const (BitVec.ofNat 32 256))) noInputs
  let w408 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w360) (.const (BitVec.ofNat 32 256))) noInputs
  let w409 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w361) (.const (BitVec.ofNat 32 256))) noInputs
  let w410 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w362) (.const (BitVec.ofNat 32 256))) noInputs
  let w411 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w363) (.const (BitVec.ofNat 32 256))) noInputs
  let w412 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w364) (.const (BitVec.ofNat 32 256))) noInputs
  let w413 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w365) (.const (BitVec.ofNat 32 256))) noInputs
  let w414 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w366) (.const (BitVec.ofNat 32 256))) noInputs
  let w415 : BitVec 32 := _root_.LeanRTL.eval (.sub (.const w367) (.const (BitVec.ofNat 32 256))) noInputs
  let w416 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w368) (.const (BitVec.ofNat 32 236)) (.const w400)) noInputs
  let w417 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w369) (.const (BitVec.ofNat 32 236)) (.const w401)) noInputs
  let w418 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w370) (.const (BitVec.ofNat 32 236)) (.const w402)) noInputs
  let w419 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w371) (.const (BitVec.ofNat 32 236)) (.const w403)) noInputs
  let w420 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w372) (.const (BitVec.ofNat 32 236)) (.const w404)) noInputs
  let w421 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w373) (.const (BitVec.ofNat 32 236)) (.const w405)) noInputs
  let w422 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w374) (.const (BitVec.ofNat 32 236)) (.const w406)) noInputs
  let w423 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w375) (.const (BitVec.ofNat 32 236)) (.const w407)) noInputs
  let w424 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w376) (.const (BitVec.ofNat 32 236)) (.const w408)) noInputs
  let w425 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w377) (.const (BitVec.ofNat 32 236)) (.const w409)) noInputs
  let w426 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w378) (.const (BitVec.ofNat 32 236)) (.const w410)) noInputs
  let w427 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w379) (.const (BitVec.ofNat 32 236)) (.const w411)) noInputs
  let w428 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w380) (.const (BitVec.ofNat 32 236)) (.const w412)) noInputs
  let w429 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w381) (.const (BitVec.ofNat 32 236)) (.const w413)) noInputs
  let w430 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w382) (.const (BitVec.ofNat 32 236)) (.const w414)) noInputs
  let w431 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w383) (.const (BitVec.ofNat 32 236)) (.const w415)) noInputs
  let w432 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w350) (.const w428)) noInputs
  let w433 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w432) (.const w428) (.const w350)) noInputs
  let w434 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w433) (.const w429)) noInputs
  let w435 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w434) (.const w429) (.const w433)) noInputs
  let w436 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w435) (.const w430)) noInputs
  let w437 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w436) (.const w430) (.const w435)) noInputs
  let w438 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w437) (.const w431)) noInputs
  let w439 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w438) (.const w431) (.const w437)) noInputs
  let w440 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w439) (.const w416)) noInputs
  let w441 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w440) (.const w416) (.const w439)) noInputs
  let w442 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w441) (.const w417)) noInputs
  let w443 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w442) (.const w417) (.const w441)) noInputs
  let w444 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w443) (.const w418)) noInputs
  let w445 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w444) (.const w418) (.const w443)) noInputs
  let w446 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w445) (.const w419)) noInputs
  let w447 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w446) (.const w419) (.const w445)) noInputs
  let w448 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w447) (.const w420)) noInputs
  let w449 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w448) (.const w420) (.const w447)) noInputs
  let w450 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w449) (.const w421)) noInputs
  let w451 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w450) (.const w421) (.const w449)) noInputs
  let w452 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w451) (.const w422)) noInputs
  let w453 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w452) (.const w422) (.const w451)) noInputs
  let w454 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w453) (.const w423)) noInputs
  let w455 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w454) (.const w423) (.const w453)) noInputs
  let w456 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w455) (.const w424)) noInputs
  let w457 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w456) (.const w424) (.const w455)) noInputs
  let w458 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w457) (.const w425)) noInputs
  let w459 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w458) (.const w425) (.const w457)) noInputs
  let w460 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w459) (.const w426)) noInputs
  let w461 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w460) (.const w426) (.const w459)) noInputs
  let w462 : BitVec 1 := _root_.LeanRTL.eval (.ult (.const w461) (.const w427)) noInputs
  let w463 : BitVec 32 := _root_.LeanRTL.eval (.mux (.const w462) (.const w427) (.const w461)) noInputs
  ⟨_root_.LeanRTL.eval (.const w463) noInputs, _root_.LeanRTL.eval (.const w399) noInputs⟩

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

end TensorCore.AdaLovelace.qmma_16832_f16_e4m3_e4m3.CycleRTL
