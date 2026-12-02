import Std

namespace TensorCore

abbrev Word := BitVec 32
abbrev Bits64 := BitVec 64

structure Format where
  bits : Nat
  eb : Word
  fb : Word
  drop : Word
  topFinite : Bool

def e4m3 : Format := ⟨8, 4, 3, 0, true⟩
def e5m2 : Format := ⟨8, 5, 2, 0, false⟩
def f16 : Format := ⟨16, 5, 10, 0, false⟩
def bf16 : Format := ⟨16, 8, 7, 0, false⟩
def tf32 : Format := ⟨32, 8, 10, 13, false⟩
def f32 : Format := ⟨32, 8, 23, 0, false⟩

structure Shape where
  m : Nat
  n : Nat
  k : Nat

def getLane (width ix : Nat) (bus : BitVec n) : BitVec width :=
  BitVec.ofNat width (bus.toNat >>> (ix * width))

def narrow (width : Nat) (w : BitVec n) : BitVec width :=
  BitVec.ofNat width w.toNat

def pack (width count : Nat) (f : Nat → BitVec w) : BitVec (count * width) :=
  BitVec.ofNat _ ((List.range count).foldl
    (fun acc ix => acc + ((narrow width (f ix)).toNat <<< (ix * width))) 0)

def lane (width ix : Nat) (bus : BitVec n) : Word :=
  narrow 32 (getLane width ix bus)

abbrev Block (l bits : Nat) := BitVec (l * bits)
abbrev A (s : Shape) (bits : Nat) := BitVec ((s.m * s.k) * bits)
abbrev B (s : Shape) (bits : Nat) := BitVec ((s.k * s.n) * bits)
abbrev Tile (s : Shape) (bits : Nat) := BitVec ((s.m * s.n) * bits)

def admits (f : I → O) (inputs : List I) (outputs : List O) : Prop :=
  outputs = inputs.map f

theorem trace_refines {I O : Type} {rtl spec : I → O} (h : ∀ i, rtl i = spec i)
    (xs : List I) (ys : List O) : admits rtl xs ys ↔ admits spec xs ys := by
  rw [show rtl = spec from funext h]

end TensorCore

namespace TensorCore.RTLGeometry

abbrev Stages := List (Nat × Nat)

abbrev Cells := List (Nat × Nat × Nat)

def linearStages (count lanes : Nat) : Stages :=
  (List.range count).map (fun j => (j * lanes, j * lanes))

def matrixCells (s : Shape) : Cells :=
  (List.range (s.m * s.n)).map (fun i => (i / s.n, i % s.n, i))

def CellAt (cells : Cells) (i : Nat) : Nat × Nat × Nat :=
  cells[i]?.getD (0, 0, 0)

theorem cellAt_matrix (s : Shape) (i : Nat) (h : i < s.m * s.n) :
    CellAt (matrixCells s) i = (i / s.n, i % s.n, i) := by
  simp [CellAt, matrixCells, h]

theorem pack_congr (width count : Nat) {f g : Nat → BitVec w}
    (h : ∀ i < count, f i = g i) : pack width count f = pack width count g := by
  unfold pack
  congr 1
  have go (xs : List Nat) (z : Nat) (hx : ∀ i ∈ xs, i < count) :
      xs.foldl (fun a i => a + ((narrow width (f i)).toNat <<< (i*width))) z =
      xs.foldl (fun a i => a + ((narrow width (g i)).toNat <<< (i*width))) z := by
    induction xs generalizing z with
    | nil => rfl
    | cons i rest ih =>
      simp only [List.foldl_cons, h i (hx i (by simp))]
      exact ih _ (fun j hj => hx j (by simp [hj]))
  exact go _ _ (fun _ hi => List.mem_range.mp hi)

end TensorCore.RTLGeometry

namespace TensorCore.StageLemmas

theorem narrow_eq (w : Nat) (x : BitVec n) : narrow w x = x.setWidth w := by
  apply BitVec.eq_of_toNat_eq
  simp [narrow, BitVec.toNat_setWidth]

theorem getLane_eq (w i : Nat) (x : BitVec n) :
    getLane w i x = x.extractLsb' (i * w) w := rfl

theorem slice_slice (x : BitVec n) (start offset width window : Nat)
    (h : offset + width ≤ window) :
    (x.extractLsb' start window).extractLsb' offset width = x.extractLsb' (start + offset) width := by
  ext i hi
  simp [show offset + i < window by omega, Nat.add_assoc]

theorem pred_mux (p : Prop) [Decidable p] (x y : BitVec n) :
    (if (if p then (1 : BitVec 1) else 0) = 1 then x else y) = (if p then x else y) := by
  by_cases h : p <;> simp [h]

private def concatLanes (w : Nat) (f : Nat → BitVec w) : (n : Nat) → BitVec (n * w)
  | 0 => 0
  | n + 1 => (f n ++ concatLanes w f n).cast (by rw [Nat.add_mul]; simp [Nat.add_comm])

private theorem concat_toNat (w n : Nat) (f : Nat → BitVec w) :
    (concatLanes w f n).toNat =
      (List.range n).foldl (fun z i => z + ((f i).toNat <<< (i * w))) 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.range_succ, List.foldl_append]
    simp only [concatLanes, List.foldl_cons, List.foldl_nil, BitVec.toNat_cast, BitVec.toNat_append, ih]
    rw [← ih, Nat.add_comm]
    exact (Nat.shiftLeft_add_eq_or_of_lt (concatLanes w f n).isLt _).symm

private theorem concat_pack (w n : Nat) (f : Nat → BitVec w) : concatLanes w f n = pack w n f := by
  apply BitVec.eq_of_toNat_eq
  simp only [pack, narrow, BitVec.ofNat_toNat, BitVec.setWidth_eq, ← concat_toNat]

theorem lane_pack (f : Nat → BitVec w) (i n : Nat) (h : i < n) :
    getLane w i (pack w n f) = f i := by
  rw [← concat_pack, getLane_eq]
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases he : i = n
    · subst i
      simp [concatLanes, BitVec.extractLsb'_cast, BitVec.extractLsb'_append_eq_left]
    · have hlt : i < n := by omega
      have hbits : i * w + w ≤ n * w := by
        simpa [Nat.add_mul] using Nat.mul_le_mul_right w (show i + 1 ≤ n by omega)
      simpa [concatLanes, BitVec.extractLsb'_cast, BitVec.extractLsb'_append_eq_of_add_le hbits] using ih hlt

theorem pack_narrow (w n : Nat) (f : Nat → BitVec k) :
    pack w n (fun i => narrow w (f i)) = pack w n f := by
  have hw (x : BitVec w) : narrow w x = x := by simp [narrow]
  simp only [pack, hw]

theorem lane_subblock (w offset count k : Nat) (x : BitVec n) (h : k < count) :
    getLane w k (x.extractLsb' (offset * w) (count * w)) = getLane w (offset + k) x := by
  simp only [getLane_eq]
  have hle : k * w + w ≤ count * w := by
    simpa [Nat.add_mul] using Nat.mul_le_mul_right w (show k + 1 ≤ count by omega)
  rw [slice_slice _ _ _ _ _ hle, Nat.add_mul]

end TensorCore.StageLemmas
