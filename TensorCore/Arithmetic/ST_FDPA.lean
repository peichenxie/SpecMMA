import TensorCore.Arithmetic.FDPACommon

namespace TensorCore.STFDPA
open WideMMA

/-- Apply the tile's block scales to every product exponent before alignment. -/
def prepareWith (u : Arithmetic) (product : LaneProduct) (decodeScale : Word → Bool → Term64)
    (p : WideMMA.Profile) (a b : Nat → Word) (c : Word) (alpha beta : Nat → Word) : Prepared :=
  let sa := decodeScale (alpha 0) false
  let sb := decodeScale (beta 0) false
  withAccumulator u p c (laneProducts u product p sa sb a b)

abbrev prepare := prepareWith reference laneTerm scaleDecode
abbrev prepareRTL := prepareWith RTL.arithmetic RTL.laneTerm RTL.scaleDecode

theorem preparation_matches (p : WideMMA.Profile) : prepareRTL p = prepare p := by
  unfold prepareRTL prepare
  rw [RTL.arithmetic_matches, RTL.laneTerm_matches, RTL.scaleDecode_matches]

end TensorCore.STFDPA
