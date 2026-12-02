import TensorCore.AdaLovelace.QMMA_16832_F16_E5M2_E4M3.seq.leanrtl
import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.AdaLovelace.qmma_16832_f16_e5m2_e4m3.CycleProof
open TensorCore
open TensorCore.StageLemmas
open TensorCore.OrderedPipeline

private def packTerm (t : Term) : BitVec 67 :=
  t.mag ++ t.expo ++ BitVec.ofBool t.neg ++ BitVec.ofBool t.isNan ++ BitVec.ofBool t.isInf

private def unpackTerm (t : BitVec 67) : Term :=
  ⟨t.extractLsb' 35 32, t.extractLsb' 3 32, t.getLsbD 2, t.getLsbD 1, t.getLsbD 0⟩

private theorem unpack_pack (t : Term) : unpackTerm (packTerm t) = t := by
  rcases t with ⟨mag, expo, neg, nan, inf⟩
  simp only [packTerm, unpackTerm, Term.mk.injEq, Word]
  bv_decide

private abbrev termAt (a : BitVec 128) (b : BitVec 128) (i : Nat) : Term :=
  TFDPA.product profile (lane 8 i a) (lane 8 i b)

private abbrev terms (a : BitVec 128) (b : BitVec 128) : List Term :=
  [termAt a b 0, termAt a b 1, termAt a b 2, termAt a b 3, termAt a b 4, termAt a b 5, termAt a b 6, termAt a b 7, termAt a b 8, termAt a b 9, termAt a b 10, termAt a b 11, termAt a b 12, termAt a b 13, termAt a b 14, termAt a b 15]

private abbrev carry (c : BitVec 16) := TFDPA.accumulator profile (narrow 32 c)

set_option maxRecDepth 8192
set_option exponentiation.threshold 2048
set_option linter.unusedSimpArgs false

private theorem decodeMag_e5m2 (x : BitVec 8) :
    (TFDPA.decode e5m2 (narrow 32 x)).mag =
    (if (0#27 ++ x.extractLsb' 2 5) = 0#32
      then 0#30 ++ x.extractLsb' 0 2 else 1#30 ++ x.extractLsb' 0 2) := by
  simp only [TFDPA.decode, e5m2, TFDPA.ones, narrow_eq, Word]
  bv_decide

private theorem decodeMag_e4m3 (x : BitVec 8) :
    (TFDPA.decode e4m3 (narrow 32 x)).mag =
    (if (0#28 ++ x.extractLsb' 3 4) = 0#32
      then 0#29 ++ x.extractLsb' 0 3 else 1#29 ++ x.extractLsb' 0 3) := by
  simp only [TFDPA.decode, e4m3, TFDPA.ones, narrow_eq, Word]
  bv_decide

private theorem carry_eq (c : BitVec 16) : CycleRTL.Raw.carry c = packTerm (carry c) := by
  simp only [CycleRTL.Raw.carry, _root_.LeanRTL.eval, packTerm, carry, TFDPA.accumulator,
    TFDPA.decode, TFDPA.rescale, TFDPA.maxExp, TFDPA.ones, profile, e5m2, e4m3, f16, narrow_eq, Word]
  bv_decide (timeout := 60) (embeddedConstraintSubst := false)

set_option maxHeartbeats 0 in
private theorem products_eq (a : BitVec 128) (b : BitVec 128) :
    (CycleRTL.prepare a b 0).products = (terms a b).map packTerm := by
  simp only [CycleRTL.prepare, terms, List.map_cons, List.map_nil, List.cons.injEq, and_true]
  repeat' apply And.intro
  all_goals
    simp only [CycleRTL.Raw.product0, CycleRTL.Raw.product1, CycleRTL.Raw.product2, CycleRTL.Raw.product3, CycleRTL.Raw.product4, CycleRTL.Raw.product5, CycleRTL.Raw.product6, CycleRTL.Raw.product7, CycleRTL.Raw.product8, CycleRTL.Raw.product9, CycleRTL.Raw.product10, CycleRTL.Raw.product11, CycleRTL.Raw.product12, CycleRTL.Raw.product13, CycleRTL.Raw.product14, CycleRTL.Raw.product15,
      _root_.LeanRTL.eval, BitVec.setWidth_ushiftRight_eq_extractLsb, BitVec.not_not, pred_mux,
      packTerm, termAt, TFDPA.product, TFDPA.rescale, profile, lane, getLane_eq, decodeMag_e5m2, decodeMag_e4m3]
    simp only [TFDPA.decode, TFDPA.maxExp, TFDPA.ones, e5m2, e4m3, f16, narrow_eq, Word,
      slice_slice _ _ 2 5 8 (by decide), slice_slice _ _ 0 2 8 (by decide),
      slice_slice _ _ 3 4 8 (by decide), slice_slice _ _ 0 3 8 (by decide)]
    bv_decide (timeout := 60) (embeddedConstraintSubst := false)

set_option maxHeartbeats 0 in
private theorem summary_eq (a : BitVec 128) (b : BitVec 128) (c : BitVec 16) :
    CycleRTL.Raw.summary a b c =
      ((terms a b).foldl (fun e t => TFDPA.maxExp e t.expo) (carry c).expo,
       (terms a b).foldl (fun f t => f ||| TFDPA.flags t) (TFDPA.flags (carry c))) := by
  apply Prod.ext
  all_goals
    simp (config := {zeta := false}) only [CycleRTL.Raw.summary, _root_.LeanRTL.eval,
      BitVec.setWidth_ushiftRight_eq_extractLsb, BitVec.not_not, pred_mux,
      terms, termAt, carry, TFDPA.accumulator, TFDPA.product, TFDPA.rescale, TFDPA.flags,
      profile, lane, getLane_eq, decodeMag_e5m2, decodeMag_e4m3, List.foldl_cons, List.foldl_nil, Prod.fst, Prod.snd]
    simp (config := {zeta := false}) only [TFDPA.decode, TFDPA.maxExp, TFDPA.ones, e5m2, e4m3, f16,
      narrow_eq, Word,
      slice_slice _ _ 2 5 8 (by decide), slice_slice _ _ 0 2 8 (by decide),
      slice_slice _ _ 3 4 8 (by decide), slice_slice _ _ 0 3 8 (by decide)]
    bv_decide (timeout := 180) (embeddedConstraintSubst := false)

set_option maxHeartbeats 0 in
private theorem sum_eq (c p0 p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 : BitVec 67) (e : Word) :
    CycleRTL.Raw.sum c p0 p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 e =
      (List.map unpackTerm [p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15]).foldl
        (fun z t => z + TFDPA.align e t) (TFDPA.align e (unpackTerm c)) := by
  simp (config := {zeta := false}) only [CycleRTL.Raw.sum, _root_.LeanRTL.eval, List.foldl_cons,
    List.foldl_nil, List.map_cons, List.map_nil, TFDPA.align, unpackTerm, Word]
  bv_decide (timeout := 120) (embeddedConstraintSubst := false)

private theorem encode_eq (z e f : Word) :
    CycleRTL.Raw.cellOutput (CycleRTL.Raw.encode z e f) = narrow 16 (TFDPA.finish profile z e f) := by
  rw [← finish_refines]
  simp (config := {zeta := false}) only [CycleRTL.Raw.cellOutput, CycleRTL.Raw.encode, _root_.LeanRTL.eval,
    TFDPARTL.finish, TFDPARTL.encodeFinite, TFDPARTL.quantize, TFDPARTL.topBit,
    TFDPARTL.lowMask, TFDPARTL.maximum, profile, e5m2, e4m3, f16, narrow_eq, Word]
  bv_decide (timeout := 60) (embeddedConstraintSubst := false)

@[simp] private theorem sumExp_eq (x : Word) : CycleRTL.Raw.sumExp x = x := rfl
@[simp] private theorem sumFlags_eq (x : Word) : CycleRTL.Raw.sumFlags x = x := rfl

theorem stage_fdpa_correct (a : BitVec 128) (b : BitVec 128) (c : BitVec 16) :
    CycleRTL.encode (CycleRTL.accumulate (CycleRTL.prepare a b c)) = fdpaSpec a b c := by
  have hp : (CycleRTL.prepare a b c).products = (terms a b).map packTerm := products_eq a b
  have length_and_terms :
      (List.range 16).map (fun i => unpackTerm (((terms a b).map packTerm)[i]?.getD 0)) = terms a b := by
    simp only [terms, List.range_succ, List.range_zero, List.nil_append, List.cons_append,
      List.map_append, List.map_cons, List.map_nil, List.getElem?_cons_succ, List.getElem?_cons_zero,
      Option.getD_some, unpack_pack]
  unfold CycleRTL.encode
  rw [encode_eq]
  unfold fdpaSpec TFDPA.fdpaPort TFDPA.fdpa
  simp only [CycleRTL.accumulate, sum_eq, sumExp_eq, sumFlags_eq, hp]
  change narrow 16 (TFDPA.finish profile
    (((List.range 16).map (fun i => unpackTerm (((terms a b).map packTerm)[i]?.getD 0))).foldl
      (fun z t => z + TFDPA.align (CycleRTL.Raw.summary a b c).1 t)
      (TFDPA.align (CycleRTL.Raw.summary a b c).1 (unpackTerm (CycleRTL.Raw.carry c))))
    (CycleRTL.Raw.summary a b c).1 (CycleRTL.Raw.summary a b c).2) = _
  rw [length_and_terms, carry_eq, unpack_pack, summary_eq]
  rfl

private theorem route_matches : CycleRTL.cells = RTLGeometry.matrixCells shape := rfl

private theorem finish_narrow_id (z e f : Word) :
    narrow 32 (narrow 16 (TFDPA.finish profile z e f)) = TFDPA.finish profile z e f := by
  rw [← finish_refines]
  simp (config := {zeta := false}) only [TFDPARTL.finish, TFDPARTL.encodeFinite, TFDPARTL.quantize,
    TFDPARTL.topBit, TFDPARTL.lowMask, TFDPARTL.maximum, profile, e5m2, e4m3, f16, narrow_eq, Word]
  bv_decide (timeout := 60)

@[simp] private theorem skewA0_eq (x : BitVec 256) :
    CycleRTL.Raw.skewA0 x = x.extractLsb' 128 128 := by
  simp only [CycleRTL.Raw.skewA0, _root_.LeanRTL.eval]
  bv_decide

@[simp] private theorem skewA1_eq (x : BitVec 128) : CycleRTL.Raw.skewA1 x = x := rfl
@[simp] private theorem skewA2_eq (x : BitVec 128) : CycleRTL.Raw.skewA2 x = x := rfl

@[simp] private theorem skewB0_eq (x : BitVec 256) :
    CycleRTL.Raw.skewB0 x = x.extractLsb' 128 128 := by
  simp only [CycleRTL.Raw.skewB0, _root_.LeanRTL.eval]
  bv_decide

@[simp] private theorem skewB1_eq (x : BitVec 128) : CycleRTL.Raw.skewB1 x = x := rfl
@[simp] private theorem skewB2_eq (x : BitVec 128) : CycleRTL.Raw.skewB2 x = x := rfl

private theorem fdpa_slice_eq (offset : Nat) (a : BitVec 256) (b : BitVec 256) (c : Word) :
    TFDPA.fdpa profile
      (fun j => lane 8 j (a.extractLsb' (offset * 8) 128))
      (fun j => lane 8 j (b.extractLsb' (offset * 8) 128)) c =
    TFDPA.fdpa profile
      (fun j => lane 8 (offset + j) a)
      (fun j => lane 8 (offset + j) b) c := by
  have hp :
      (List.range profile.l).map (fun j =>
        TFDPA.product profile
          (lane 8 j (a.extractLsb' (offset * 8) 128))
          (lane 8 j (b.extractLsb' (offset * 8) 128))) =
      (List.range profile.l).map (fun j =>
        TFDPA.product profile (lane 8 (offset + j) a) (lane 8 (offset + j) b)) := by
    apply List.map_congr_left
    intro j hj
    have h : j < 16 := List.mem_range.mp hj
    simp only [lane, lane_subblock 8 offset 16 j a h, lane_subblock 8 offset 16 j b h]
  unfold TFDPA.fdpa
  rw [hp]

private theorem fdpa_narrow_id (fa fb : Nat → Word) (c : Word) :
    narrow 32 (narrow 16 (TFDPA.fdpa profile fa fb c)) = TFDPA.fdpa profile fa fb c :=
  finish_narrow_id _ _ _

private theorem step_cell_eq (a : A shape 8) (b : B shape 8) (r s off : Nat)
    (hoff : off + 16 ≤ 32) (carry_in : Word) :
    TFDPA.fdpa profile
      (fun j => lane 8 (off + j) (getLane 256 r a))
      (fun j => lane 8 (off + j) (pack 8 32 (fun q => getLane 8 (q * shape.n + s) b)))
      carry_in =
    TFDPA.fdpa profile
      (fun j => lane 8 (r * 32 + (off + j)) a)
      (fun j => lane 8 ((off + j) * shape.n + s) b) carry_in := by
  have hp :
      (List.range profile.l).map (fun j =>
        TFDPA.product profile
          (lane 8 (off + j) (getLane 256 r a))
          (lane 8 (off + j) (pack 8 32 (fun q => getLane 8 (q * shape.n + s) b)))) =
      (List.range profile.l).map (fun j =>
        TFDPA.product profile (lane 8 (r * 32 + (off + j)) a) (lane 8 ((off + j) * shape.n + s) b)) := by
    apply List.map_congr_left
    intro j hj
    have h : j < 16 := List.mem_range.mp hj
    have hk : off + j < 32 := by omega
    have hrow : getLane 8 (off + j) (getLane 256 r a) = getLane 8 (r * 32 + (off + j)) a := by
      simpa [getLane_eq, Nat.mul_assoc] using lane_subblock 8 (r * 32) 32 (off + j) a hk
    simp only [lane, hrow, lane_pack _ (off + j) 32 hk]
  unfold TFDPA.fdpa
  rw [hp]

section
attribute [local irreducible] TFDPA.fdpa

theorem stage_dpa_correct (a : BitVec 256) (b : BitVec 256) (c : BitVec 16) :
    CycleRTL.encode (CycleRTL.accumulate (CycleRTL.prepare
      (CycleRTL.Raw.skewA2 (CycleRTL.Raw.skewA1 (CycleRTL.Raw.skewA0 a)))
      (CycleRTL.Raw.skewB2 (CycleRTL.Raw.skewB1 (CycleRTL.Raw.skewB0 b)))
      (CycleRTL.encode (CycleRTL.accumulate (CycleRTL.prepare
        (a.extractLsb' 0 128) (b.extractLsb' 0 128) c))))) = dpaSpec a b c := by
  rw [stage_fdpa_correct, stage_fdpa_correct, skewA2_eq, skewA1_eq, skewA0_eq,
      skewB2_eq, skewB1_eq, skewB0_eq]
  have h0 := fdpa_slice_eq 0 a b (narrow 32 c)
  simp only [Nat.zero_mul, Nat.zero_add] at h0
  have h1 := fdpa_slice_eq 16 a b (TFDPA.fdpa profile (fun j => lane 8 j a) (fun j => lane 8 j b) (narrow 32 c))
  have hw := fdpa_narrow_id (fun j => lane 8 j a) (fun j => lane 8 j b) (narrow 32 c)
  have hr2 : List.range (2 : Nat) = [0, 1] := rfl
  unfold fdpaSpec dpaSpec TFDPA.fdpaPort TFDPA.dpaPort TFDPA.dpa
  dsimp only [profile, e5m2, e4m3, f16]
  rw [hr2]
  simp only [List.foldl_cons, List.foldl_nil, Nat.zero_mul, Nat.zero_add, Nat.one_mul]
  change narrow 16 (TFDPA.fdpa profile
    (fun j => lane 8 j (a.extractLsb' (16 * 8) 128))
    (fun j => lane 8 j (b.extractLsb' (16 * 8) 128))
    (narrow 32 (narrow 16 (TFDPA.fdpa profile
      (fun j => lane 8 j (a.extractLsb' 0 128))
      (fun j => lane 8 j (b.extractLsb' 0 128)) (narrow 32 c))))) = _
  rw [h0, hw, h1]
  rfl

private theorem packed_cell (a : A shape 8) (b : B shape 8) (c : Tile shape 16) (r s : Nat) :
    dpaSpec (getLane 256 r a) (pack 8 32 (fun j => getLane 8 (j * shape.n + s) b))
      (getLane 16 (r * shape.n + s) c) = narrow 16 (TFDPA.element profile a b c r s) := by
  have hr2 : List.range (2 : Nat) = [0, 1] := rfl
  unfold dpaSpec TFDPA.dpaPort TFDPA.element TFDPA.dpa
  dsimp only [profile, shape, e5m2, e4m3, f16]
  rw [hr2]
  simp only [List.foldl_cons, List.foldl_nil, Nat.zero_mul, Nat.one_mul]
  change narrow 16 (TFDPA.fdpa profile
    (fun j => lane 8 (16 + j) (getLane 256 r a))
    (fun j => lane 8 (16 + j) (pack 8 32 (fun q => getLane 8 (q * shape.n + s) b)))
    (TFDPA.fdpa profile
      (fun j => lane 8 (0 + j) (getLane 256 r a))
      (fun j => lane 8 (0 + j) (pack 8 32 (fun q => getLane 8 (q * shape.n + s) b)))
      (lane 16 (r * 8 + s) c))) =
    narrow 16 (TFDPA.fdpa profile
      (fun j => lane 8 (r * 32 + (16 + j)) a) (fun j => lane 8 ((16 + j) * 8 + s) b)
      (TFDPA.fdpa profile
        (fun j => lane 8 (r * 32 + (0 + j)) a) (fun j => lane 8 ((0 + j) * 8 + s) b)
        (lane 16 (r * 8 + s) c)))
  rw [step_cell_eq a b r s 0 (by omega), step_cell_eq a b r s 16 (by omega)]
  rfl

end

section
attribute [local irreducible] CycleRTL.prepare CycleRTL.accumulate CycleRTL.encode
  CycleRTL.Raw.skewA0 CycleRTL.Raw.skewA1 CycleRTL.Raw.skewA2
  CycleRTL.Raw.skewB0 CycleRTL.Raw.skewB1 CycleRTL.Raw.skewB2

theorem staged_mma_correct (a : A shape 8) (b : B shape 8) (c : Tile shape 16) :
    CycleRTL.encodeTile (CycleRTL.accumulateTile (CycleRTL.prepareTile1
      (CycleRTL.skewTileA2 (CycleRTL.skewTileA1 (CycleRTL.skewTileA0 a)))
      (CycleRTL.skewTileB2 (CycleRTL.skewTileB1 (CycleRTL.skewTileB0 b)))
      (CycleRTL.encodeCells (CycleRTL.accumulateTile (CycleRTL.prepareTile0 a b c))))) =
      mmaSpec a b c := by
  let f := fun i : Nat =>
    CycleRTL.encode (CycleRTL.accumulateTile (CycleRTL.prepareTile1
      (CycleRTL.skewTileA2 (CycleRTL.skewTileA1 (CycleRTL.skewTileA0 a)))
      (CycleRTL.skewTileB2 (CycleRTL.skewTileB1 (CycleRTL.skewTileB0 b)))
      (CycleRTL.encodeCells (CycleRTL.accumulateTile (CycleRTL.prepareTile0 a b c)))) i)
  let g := fun i : Nat => TFDPA.element profile a b c (i / shape.n) (i % shape.n)
  change pack 16 128 f = pack 16 128 g
  refine (RTLGeometry.pack_congr 16 128 (f := f) (g := fun i => narrow 16 (g i)) ?_).trans
    (pack_narrow 16 128 g)
  intro i hi
  simp only [f, g, CycleRTL.accumulateTile, CycleRTL.prepareTile1, CycleRTL.encodeCells,
    CycleRTL.prepareTile0, CycleRTL.skewTileA2, CycleRTL.skewTileA1, CycleRTL.skewTileA0,
    CycleRTL.skewTileB2, CycleRTL.skewTileB1, CycleRTL.skewTileB0,
    CycleRTL.rowVec, CycleRTL.colVec, CycleRTL.cellC, route_matches,
    RTLGeometry.cellAt_matrix shape i hi, stage_dpa_correct]
  have h := Nat.div_add_mod' i shape.n
  simpa only [h] using packed_cell a b c (i / shape.n) (i % shape.n)

end

private def active (valid : Bool) (d : Tile shape 16) : Option (Tile shape 16) :=
  if valid then some d else none

@[simp] private theorem captureA_eq (x : BitVec 4096) : CycleRTL.Raw.captureA x = x := rfl
@[simp] private theorem captureB_eq (x : BitVec 2048) : CycleRTL.Raw.captureB x = x := rfl
@[simp] private theorem captureC_eq (x : BitVec 2048) : CycleRTL.Raw.captureC x = x := rfl

@[simp] private theorem valid0_eq (r v : Bool) :
    (CycleRTL.Raw.valid0 (BitVec.ofBool r) (BitVec.ofBool v)).getLsbD 0 = (!r && v) := by
  cases r <;> cases v <;> rfl
@[simp] private theorem valid1_eq (r v : Bool) :
    (CycleRTL.Raw.valid1 (BitVec.ofBool r) (BitVec.ofBool v)).getLsbD 0 = (!r && v) := by
  cases r <;> cases v <;> rfl
@[simp] private theorem valid2_eq (r v : Bool) :
    (CycleRTL.Raw.valid2 (BitVec.ofBool r) (BitVec.ofBool v)).getLsbD 0 = (!r && v) := by
  cases r <;> cases v <;> rfl
@[simp] private theorem valid3_eq (r v : Bool) :
    (CycleRTL.Raw.valid3 (BitVec.ofBool r) (BitVec.ofBool v)).getLsbD 0 = (!r && v) := by
  cases r <;> cases v <;> rfl
@[simp] private theorem valid4_eq (r v : Bool) :
    (CycleRTL.Raw.valid4 (BitVec.ofBool r) (BitVec.ofBool v)).getLsbD 0 = (!r && v) := by
  cases r <;> cases v <;> rfl
@[simp] private theorem valid5_eq (r v : Bool) :
    (CycleRTL.Raw.valid5 (BitVec.ofBool r) (BitVec.ofBool v)).getLsbD 0 = (!r && v) := by
  cases r <;> cases v <;> rfl
@[simp] private theorem valid6_eq (r v : Bool) :
    (CycleRTL.Raw.valid6 (BitVec.ofBool r) (BitVec.ofBool v)).getLsbD 0 = (!r && v) := by
  cases r <;> cases v <;> rfl

@[simp] private theorem outValid_eq (v : Bool) :
    (CycleRTL.Raw.outValid (BitVec.ofBool v)).getLsbD 0 = v := by
  cases v <;> rfl
@[simp] private theorem outData_eq (v : Bool) (d : BitVec 2048) :
    CycleRTL.Raw.outData (BitVec.ofBool v) d = (if v then d else 0) := by
  cases v <;> rfl

def Related (r : CycleRTL.State) (s : CycleSpec.State) : Prop :=
  active r.valid_q0 (mmaSpec r.a_q r.b_q r.c_q) = (s 0).map TransactionSpec.execute ∧
  active r.valid_q1 (CycleRTL.encodeTile (CycleRTL.accumulateTile (CycleRTL.prepareTile1
    (CycleRTL.skewTileA2 (CycleRTL.skewTileA1 r.a1_q0))
    (CycleRTL.skewTileB2 (CycleRTL.skewTileB1 r.b1_q0))
    (CycleRTL.encodeCells (CycleRTL.accumulateTile r.g0_prep_q))))) = (s 1).map TransactionSpec.execute ∧
  active r.valid_q2 (CycleRTL.encodeTile (CycleRTL.accumulateTile (CycleRTL.prepareTile1
    (CycleRTL.skewTileA2 r.a1_q1) (CycleRTL.skewTileB2 r.b1_q1)
    (CycleRTL.encodeCells r.g0_acc_q)))) = (s 2).map TransactionSpec.execute ∧
  active r.valid_q3 (CycleRTL.encodeTile (CycleRTL.accumulateTile (CycleRTL.prepareTile1
    r.a1_q2 r.b1_q2 r.carry1_q))) = (s 3).map TransactionSpec.execute ∧
  active r.valid_q4 (CycleRTL.encodeTile (CycleRTL.accumulateTile r.g1_prep_q)) = (s 4).map TransactionSpec.execute ∧
  active r.valid_q5 (CycleRTL.encodeTile r.g1_acc_q) = (s 5).map TransactionSpec.execute ∧
  active r.out_valid r.result_q = (s 6).map TransactionSpec.execute

private theorem observe_eq {r : CycleRTL.State} {s : CycleSpec.State} (h : Related r s) :
    CycleRTL.observe r = CycleSpec.observe s := by
  have h6 := h.2.2.2.2.2.2
  unfold CycleRTL.observe CycleSpec.observe specObserve CycleSpec.latency
  simp only [outValid_eq, outData_eq]
  rw [← h6]
  cases r.out_valid <;> simp [active, pins] <;> rfl

theorem reset_establishes (r : CycleRTL.State) (i : CycleSpec.Input) (h : i.rst = true) :
    Related (CycleRTL.step r i) CycleSpec.empty := by
  simp only [Related, CycleRTL.step, valid0_eq, valid1_eq, valid2_eq, valid3_eq, valid4_eq, valid5_eq, valid6_eq]
  simp [CycleSpec.empty, active, h]

theorem step_refines {r : CycleRTL.State} {s : CycleSpec.State}
    (h : Related r s) (i : CycleSpec.Input) :
    Related (CycleRTL.step r i) (CycleSpec.step s i) := by
  rcases h with ⟨h0, h1, h2, h3, h4, h5, _⟩
  rcases i with ⟨rst, iv, ⟨ia, ib, ic⟩⟩
  cases rst with
  | true =>
    simpa [CycleSpec.step, specStep] using reset_establishes r ⟨true, iv, (ia, ib, ic)⟩ rfl
  | false =>
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp only [CycleRTL.step, valid0_eq, captureA_eq, captureB_eq, captureC_eq]
      simp [CycleSpec.step, specStep, TransactionSpec.execute, active]
    · simp only [CycleRTL.step, valid1_eq, staged_mma_correct]
      simpa [CycleSpec.step, specStep] using h0
    · simp only [CycleRTL.step, valid2_eq]
      simpa [CycleSpec.step, specStep] using h1
    · simp only [CycleRTL.step, valid3_eq]
      simpa [CycleSpec.step, specStep] using h2
    · simp only [CycleRTL.step, valid4_eq]
      simpa [CycleSpec.step, specStep] using h3
    · simp only [CycleRTL.step, valid5_eq]
      simpa [CycleSpec.step, specStep] using h4
    · simp only [CycleRTL.step, valid6_eq]
      simpa [CycleSpec.step, specStep] using h5

theorem trace_refines {r : CycleRTL.State} {s : CycleSpec.State} (h : Related r s)
    (inputs : List CycleSpec.Input) : CycleRTL.trace r inputs = CycleSpec.trace s inputs := by
  induction inputs generalizing r s with
  | nil => rfl
  | cons i is ih =>
    have next := step_refines h i
    simp only [CycleRTL.trace, OrderedPipeline.trace, observe_eq next, ih next]

theorem trace_refines_after_reset (r : CycleRTL.State) (reset : CycleSpec.Input)
    (h : reset.rst = true) (inputs : List CycleSpec.Input) :
    CycleRTL.trace r (reset :: inputs) =
      CycleSpec.observe CycleSpec.empty :: CycleSpec.trace CycleSpec.empty inputs := by
  have next := reset_establishes r reset h
  simp only [CycleRTL.trace, observe_eq next, trace_refines next inputs]

theorem transactions_refine_after_reset (r : CycleRTL.State) (reset : CycleSpec.Input)
    (h : reset.rst = true) (inputs : List CycleSpec.Input) :
    outputValues (CycleRTL.trace r (reset :: inputs)) =
      TransactionSpec.trace (CycleSpec.completedRequests inputs) := by
  rw [trace_refines_after_reset r reset h]
  exact CycleSpec.refines_transactions inputs

theorem output_after_six_cycles (r : CycleRTL.State)
    (i0 i1 i2 i3 i4 i5 i6 : CycleSpec.Input) :
    CycleRTL.observe (CycleRTL.step (CycleRTL.step (CycleRTL.step (CycleRTL.step
      (CycleRTL.step (CycleRTL.step (CycleRTL.step r i0) i1) i2) i3) i4) i5) i6) =
      if !i0.rst && i0.in_valid && !i1.rst && !i2.rst && !i3.rst && !i4.rst && !i5.rst && !i6.rst
      then ⟨true, TransactionSpec.execute i0.data⟩ else ⟨false, 0⟩ := by
  rcases i0 with ⟨ir, iv, ⟨ia, ib, ic⟩⟩
  simp only [CycleRTL.step, CycleRTL.observe, staged_mma_correct, TransactionSpec.execute,
    captureA_eq, captureB_eq, captureC_eq,
    valid0_eq, valid1_eq, valid2_eq, valid3_eq, valid4_eq, valid5_eq, valid6_eq,
    outValid_eq, outData_eq]
  cases ir <;> cases iv <;> cases i1.rst <;> cases i2.rst <;> cases i3.rst <;>
    cases i4.rst <;> cases i5.rst <;> cases i6.rst <;> rfl

theorem dpa_output_after_five (r : CycleRTL.DPAState)
    (i0 i1 i2 i3 i4 i5 : CycleSpec.DPARequest) :
    CycleRTL.dpaObserve (CycleRTL.dpaStep (CycleRTL.dpaStep (CycleRTL.dpaStep
      (CycleRTL.dpaStep (CycleRTL.dpaStep (CycleRTL.dpaStep r i0) i1) i2) i3) i4) i5) =
      (let (a, b, c) := i0; dpaSpec a b c) := by
  rcases i0 with ⟨a, b, c⟩
  exact stage_dpa_correct a b c

theorem dpa_trace_refines (r : CycleRTL.DPAState) (inputs : List CycleSpec.DPARequest) :
    (CycleRTL.dpaTrace r inputs).drop 5 = CycleSpec.completedDPA inputs := by
  induction inputs generalizing r with
  | nil => rfl
  | cons i0 inputs ih =>
    cases inputs with
    | nil => rfl
    | cons i1 inputs =>
      cases inputs with
      | nil => rfl
      | cons i2 inputs =>
        cases inputs with
        | nil => rfl
        | cons i3 inputs =>
          cases inputs with
          | nil => rfl
          | cons i4 inputs =>
            cases inputs with
            | nil => rfl
            | cons i5 rest =>
              rcases i0 with ⟨a, b, c⟩
              change CycleRTL.dpaObserve
                (CycleRTL.dpaStep (CycleRTL.dpaStep (CycleRTL.dpaStep
                  (CycleRTL.dpaStep (CycleRTL.dpaStep (CycleRTL.dpaStep r (a, b, c)) i1) i2) i3) i4) i5) ::
                (CycleRTL.dpaTrace (CycleRTL.dpaStep r (a, b, c)) (i1 :: i2 :: i3 :: i4 :: i5 :: rest)).drop 5 =
                dpaSpec a b c :: CycleSpec.completedDPA (i1 :: i2 :: i3 :: i4 :: i5 :: rest)
              rw [dpa_output_after_five, ih]
              rfl

theorem fdpa_output_after_two (r : CycleRTL.FDPAState) (i j k : CycleSpec.FDPARequest) :
    CycleRTL.fdpaObserve (CycleRTL.fdpaStep (CycleRTL.fdpaStep (CycleRTL.fdpaStep r i) j) k) =
      (let (a, b, c) := i; fdpaSpec a b c) := by
  rcases i with ⟨a, b, c⟩
  exact stage_fdpa_correct a b c

theorem fdpa_trace_refines (r : CycleRTL.FDPAState) (inputs : List CycleSpec.FDPARequest) :
    (CycleRTL.fdpaTrace r inputs).drop 2 = CycleSpec.completedFDPA inputs := by
  induction inputs generalizing r with
  | nil => rfl
  | cons i inputs ih =>
    cases inputs with
    | nil => rfl
    | cons j inputs =>
      cases inputs with
      | nil => rfl
      | cons k rest =>
        rcases i with ⟨a, b, c⟩
        change CycleRTL.fdpaObserve
          (CycleRTL.fdpaStep (CycleRTL.fdpaStep (CycleRTL.fdpaStep r (a, b, c)) j) k) ::
          (CycleRTL.fdpaTrace (CycleRTL.fdpaStep r (a, b, c)) (j :: k :: rest)).drop 2 =
          fdpaSpec a b c :: CycleSpec.completedFDPA (j :: k :: rest)
        rw [fdpa_output_after_two, ih]
        rfl

end TensorCore.AdaLovelace.qmma_16832_f16_e5m2_e4m3.CycleProof
