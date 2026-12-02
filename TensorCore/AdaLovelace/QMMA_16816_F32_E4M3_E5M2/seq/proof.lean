import TensorCore.AdaLovelace.QMMA_16816_F32_E4M3_E5M2.seq.leanrtl
import TensorCore.Arithmetic.T_FDPA

namespace TensorCore.AdaLovelace.qmma_16816_f32_e4m3_e5m2.CycleProof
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

private abbrev carry (c : BitVec 32) := TFDPA.accumulator profile (narrow 32 c)

set_option maxRecDepth 8192
set_option exponentiation.threshold 4096
set_option linter.unusedSimpArgs false

private theorem decodeMag_e4m3 (x : BitVec 8) :
    (TFDPA.decode e4m3 (narrow 32 x)).mag =
    (if (0#28 ++ x.extractLsb' 3 4) = 0#32
      then 0#29 ++ x.extractLsb' 0 3 else 1#29 ++ x.extractLsb' 0 3) := by
  simp only [TFDPA.decode, e4m3, TFDPA.ones, narrow_eq, Word]
  bv_decide

private theorem decodeMag_e5m2 (x : BitVec 8) :
    (TFDPA.decode e5m2 (narrow 32 x)).mag =
    (if (0#27 ++ x.extractLsb' 2 5) = 0#32
      then 0#30 ++ x.extractLsb' 0 2 else 1#30 ++ x.extractLsb' 0 2) := by
  simp only [TFDPA.decode, e5m2, TFDPA.ones, narrow_eq, Word]
  bv_decide

private theorem carry_eq (c : BitVec 32) : CycleRTL.Raw.carry c = packTerm (carry c) := by
  simp only [CycleRTL.Raw.carry, _root_.LeanRTL.eval, packTerm, carry, TFDPA.accumulator,
    TFDPA.decode, TFDPA.rescale, TFDPA.maxExp, TFDPA.ones, profile, e4m3, e5m2, f32, narrow_eq, Word]
  bv_decide (timeout := 60) (embeddedConstraintSubst := false)

set_option maxHeartbeats 0 in
private theorem products_eq (a : BitVec 128) (b : BitVec 128) :
    (CycleRTL.prepare a b 0).products = (terms a b).map packTerm := by
  simp only [CycleRTL.prepare, terms, List.map_cons, List.map_nil, List.cons.injEq, and_true]
  repeat' apply And.intro
  all_goals
    simp only [CycleRTL.Raw.product0, CycleRTL.Raw.product1, CycleRTL.Raw.product2, CycleRTL.Raw.product3, CycleRTL.Raw.product4, CycleRTL.Raw.product5, CycleRTL.Raw.product6, CycleRTL.Raw.product7, CycleRTL.Raw.product8, CycleRTL.Raw.product9, CycleRTL.Raw.product10, CycleRTL.Raw.product11, CycleRTL.Raw.product12, CycleRTL.Raw.product13, CycleRTL.Raw.product14, CycleRTL.Raw.product15,
      _root_.LeanRTL.eval, BitVec.setWidth_ushiftRight_eq_extractLsb, BitVec.not_not, pred_mux,
      packTerm, termAt, TFDPA.product, TFDPA.rescale, profile, lane, getLane_eq, decodeMag_e4m3, decodeMag_e5m2]
    simp only [TFDPA.decode, TFDPA.maxExp, TFDPA.ones, e4m3, e5m2, f32, narrow_eq, Word,
      slice_slice _ _ 3 4 8 (by decide), slice_slice _ _ 0 3 8 (by decide),
      slice_slice _ _ 2 5 8 (by decide), slice_slice _ _ 0 2 8 (by decide)]
    bv_decide (timeout := 60) (embeddedConstraintSubst := false)

set_option maxHeartbeats 0 in
private theorem summary_eq (a : BitVec 128) (b : BitVec 128) (c : BitVec 32) :
    CycleRTL.Raw.summary a b c =
      ((terms a b).foldl (fun e t => TFDPA.maxExp e t.expo) (carry c).expo,
       (terms a b).foldl (fun f t => f ||| TFDPA.flags t) (TFDPA.flags (carry c))) := by
  apply Prod.ext
  all_goals
    simp (config := {zeta := false}) only [CycleRTL.Raw.summary, _root_.LeanRTL.eval,
      BitVec.setWidth_ushiftRight_eq_extractLsb, BitVec.not_not, pred_mux,
      terms, termAt, carry, TFDPA.accumulator, TFDPA.product, TFDPA.rescale, TFDPA.flags,
      profile, lane, getLane_eq, decodeMag_e4m3, decodeMag_e5m2, List.foldl_cons, List.foldl_nil, Prod.fst, Prod.snd]
    simp (config := {zeta := false}) only [TFDPA.decode, TFDPA.maxExp, TFDPA.ones, e4m3, e5m2, f32,
      narrow_eq, Word,
      slice_slice _ _ 3 4 8 (by decide), slice_slice _ _ 0 3 8 (by decide),
      slice_slice _ _ 2 5 8 (by decide), slice_slice _ _ 0 2 8 (by decide)]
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
    CycleRTL.Raw.cellOutput (CycleRTL.Raw.encode z e f) = narrow 32 (TFDPA.finish profile z e f) := by
  rw [← finish_refines]
  simp (config := {zeta := false}) only [CycleRTL.Raw.cellOutput, CycleRTL.Raw.encode, _root_.LeanRTL.eval,
    TFDPARTL.finish, TFDPARTL.encodeFinite, TFDPARTL.quantize, TFDPARTL.topBit,
    TFDPARTL.lowMask, TFDPARTL.maximum, profile, e4m3, e5m2, f32, narrow_eq, Word]
  bv_decide (timeout := 60) (embeddedConstraintSubst := false)

@[simp] private theorem sumExp_eq (x : Word) : CycleRTL.Raw.sumExp x = x := rfl
@[simp] private theorem sumFlags_eq (x : Word) : CycleRTL.Raw.sumFlags x = x := rfl

theorem stage_fdpa_correct (a : BitVec 128) (b : BitVec 128) (c : BitVec 32) :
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
  change narrow 32 (TFDPA.finish profile
    (((List.range 16).map (fun i => unpackTerm (((terms a b).map packTerm)[i]?.getD 0))).foldl
      (fun z t => z + TFDPA.align (CycleRTL.Raw.summary a b c).1 t)
      (TFDPA.align (CycleRTL.Raw.summary a b c).1 (unpackTerm (CycleRTL.Raw.carry c))))
    (CycleRTL.Raw.summary a b c).1 (CycleRTL.Raw.summary a b c).2) = _
  rw [length_and_terms, carry_eq, unpack_pack, summary_eq]
  rfl

private theorem route_matches : CycleRTL.cells = RTLGeometry.matrixCells shape := rfl

private theorem packed_cell (a : A shape 8) (b : B shape 8) (c : Tile shape 32) (r s : Nat) :
    fdpaSpec (getLane 128 r a) (pack 8 16 (fun j => getLane 8 (j * shape.n + s) b))
      (getLane 32 (r * shape.n + s) c) = narrow 32 (TFDPA.element profile a b c r s) := by
  let aa := fun j => lane 8 j (getLane 128 r a)
  let bb := fun j => lane 8 j (pack 8 16 (fun q => getLane 8 (q * shape.n + s) b))
  let aa' := fun j => lane 8 (r * shape.k + j) a
  let bb' := fun j => lane 8 (j * shape.n + s) b
  simp only [fdpaSpec, TFDPA.fdpaPort, TFDPA.element, TFDPA.dpa, profile, e4m3, e5m2, f32,
    List.range_one, List.foldl_cons, List.foldl_nil, Nat.zero_mul, Nat.zero_add]
  change narrow 32 (TFDPA.fdpa profile aa bb (lane 32 (r * shape.n + s) c)) =
    narrow 32 (TFDPA.fdpa profile aa' bb' (lane 32 (r * shape.n + s) c))
  have hp : (List.range profile.l).map (fun j => TFDPA.product profile (aa j) (bb j)) =
      (List.range profile.l).map (fun j => TFDPA.product profile (aa' j) (bb' j)) := by
    apply List.map_congr_left
    intro j hj
    have h : j < 16 := List.mem_range.mp hj
    have hrow : getLane 8 j (getLane 128 r a) = getLane 8 (r * 16 + j) a := by
      simpa [getLane_eq, Nat.mul_assoc] using lane_subblock 8 (r * 16) 16 j a h
    simp only [aa, bb, aa', bb', lane, hrow, lane_pack _ j 16 h]
    rfl
  unfold TFDPA.fdpa
  rw [hp]

section
attribute [local irreducible] CycleRTL.prepare CycleRTL.accumulate CycleRTL.encode

theorem staged_mma_correct (a : A shape 8) (b : B shape 8) (c : Tile shape 32) :
    CycleRTL.encodeTile (CycleRTL.accumulateTile (CycleRTL.prepareTile a b c)) = mmaSpec a b c := by
  let f := fun i : Nat => CycleRTL.encode (CycleRTL.accumulateTile (CycleRTL.prepareTile a b c) i)
  let g := fun i : Nat => TFDPA.element profile a b c (i / shape.n) (i % shape.n)
  change pack 32 128 f = pack 32 128 g
  refine (RTLGeometry.pack_congr 32 128 (f := f) (g := fun i => narrow 32 (g i)) ?_).trans
    (pack_narrow 32 128 g)
  intro i hi
  simp only [f, g, CycleRTL.accumulateTile, CycleRTL.prepareTile, route_matches,
    RTLGeometry.cellAt_matrix shape i hi, stage_fdpa_correct]
  have h := Nat.div_add_mod' i shape.n
  simpa only [h] using packed_cell a b c (i / shape.n) (i % shape.n)

end

private def active (valid : Bool) (d : Tile shape 32) : Option (Tile shape 32) :=
  if valid then some d else none

@[simp] private theorem captureA_eq (x : BitVec 2048) : CycleRTL.Raw.captureA x = x := rfl
@[simp] private theorem captureB_eq (x : BitVec 1024) : CycleRTL.Raw.captureB x = x := rfl
@[simp] private theorem captureC_eq (x : BitVec 4096) : CycleRTL.Raw.captureC x = x := rfl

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

@[simp] private theorem outValid_eq (v : Bool) :
    (CycleRTL.Raw.outValid (BitVec.ofBool v)).getLsbD 0 = v := by
  cases v <;> rfl
@[simp] private theorem outData_eq (v : Bool) (d : BitVec 4096) :
    CycleRTL.Raw.outData (BitVec.ofBool v) d = (if v then d else 0) := by
  cases v <;> rfl

def Related (r : CycleRTL.State) (s : CycleSpec.State) : Prop :=
  active r.valid_q0 (mmaSpec r.a_q r.b_q r.c_q) = (s 0).map TransactionSpec.execute ∧
  active r.valid_q1 (CycleRTL.encodeTile (CycleRTL.accumulateTile r.prepared_q)) = (s 1).map TransactionSpec.execute ∧
  active r.valid_q2 (CycleRTL.encodeTile r.accumulated_q) = (s 2).map TransactionSpec.execute ∧
  active r.out_valid r.result_q = (s 3).map TransactionSpec.execute

private theorem observe_eq {r : CycleRTL.State} {s : CycleSpec.State} (h : Related r s) :
    CycleRTL.observe r = CycleSpec.observe s := by
  have h3 := h.2.2.2
  unfold CycleRTL.observe CycleSpec.observe specObserve CycleSpec.latency
  simp only [outValid_eq, outData_eq]
  rw [← h3]
  cases r.out_valid <;> simp [active, pins] <;> rfl

theorem reset_establishes (r : CycleRTL.State) (i : CycleSpec.Input) (h : i.rst = true) :
    Related (CycleRTL.step r i) CycleSpec.empty := by
  simp only [Related, CycleRTL.step, valid0_eq, valid1_eq, valid2_eq, valid3_eq]
  simp [CycleSpec.empty, active, h]

theorem step_refines {r : CycleRTL.State} {s : CycleSpec.State}
    (h : Related r s) (i : CycleSpec.Input) :
    Related (CycleRTL.step r i) (CycleSpec.step s i) := by
  rcases h with ⟨h0, h1, h2, _⟩
  rcases i with ⟨rst, iv, ⟨ia, ib, ic⟩⟩
  cases rst with
  | true =>
    simpa [CycleSpec.step, specStep] using reset_establishes r ⟨true, iv, (ia, ib, ic)⟩ rfl
  | false =>
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [CycleRTL.step, valid0_eq, captureA_eq, captureB_eq, captureC_eq]
      simp [CycleSpec.step, specStep, TransactionSpec.execute, active]
    · simp only [CycleRTL.step, valid1_eq, staged_mma_correct]
      simpa [CycleSpec.step, specStep] using h0
    · simp only [CycleRTL.step, valid2_eq]
      simpa [CycleSpec.step, specStep] using h1
    · simp only [CycleRTL.step, valid3_eq]
      simpa [CycleSpec.step, specStep] using h2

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

theorem output_after_three_cycles (r : CycleRTL.State) (i j k l : CycleSpec.Input) :
    CycleRTL.observe (CycleRTL.step (CycleRTL.step (CycleRTL.step (CycleRTL.step r i) j) k) l) =
      if !i.rst && i.in_valid && !j.rst && !k.rst && !l.rst
      then ⟨true, TransactionSpec.execute i.data⟩ else ⟨false, 0⟩ := by
  rcases i with ⟨ir, iv, ⟨ia, ib, ic⟩⟩
  simp only [CycleRTL.step, CycleRTL.observe, staged_mma_correct, TransactionSpec.execute,
    captureA_eq, captureB_eq, captureC_eq, valid0_eq, valid1_eq, valid2_eq, valid3_eq,
    outValid_eq, outData_eq]
  cases ir <;> cases iv <;> cases j.rst <;> cases k.rst <;> cases l.rst <;> rfl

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

end TensorCore.AdaLovelace.qmma_16816_f32_e4m3_e5m2.CycleProof
