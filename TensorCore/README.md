# TensorCore

[Volta](Volta) · [Turing](Turing) · [Ampere](Ampere) · [Ada Lovelace](AdaLovelace) · [RTX Blackwell](RTXBlackwell)

## Per-Instruction Files & Interfaces

Each instruction directory `<Architecture>/<INSTRUCTION>/` provides independent `comb/` and `seq/` implementations:

| File | Contents |
|---|---|
| `spec.md` | Self-contained specification of ports, encodings, arithmetic, and timing |
| `spec.lean` | Executable Lean 4 specification (plus cycle and transaction specs in `seq/`) |
| `rtl.sv` | Standalone SystemVerilog RTL |
| `leanrtl.lean` | Imported LeanRTL circuit model |
| `proof.lean` | Lean 4 refinement proofs |

- **Combinational (`comb/rtl.sv`)**: Exposes an elementary arithmetic module (`fdpa_*`, `st_fdpa_*`, `gst_fdpa_*`, or `fma_*`), a dot-product module (`dpa_*`), and a matrix-tile module (`mma_*`).
- **Sequential (`seq/rtl.sv`)**: Exposes the clocked matrix module `mma_<arch>_<inst>_seq` (`clk`, active-high synchronous `rst`, `in_valid`, `out_valid`) alongside an unreset streaming element/dot-product pipeline (`fdpa_*_seq` or `dpa_*_seq`).
- **Bus Packing**: Element `0` occupies the least significant bits (`[i*W +: W]`), indexed in row-major order as `r*K + i` for $A$, `i*N + s` for $B$, and `r*N + s` for $C$ and $D$.

## Arithmetic Datapaths & Shared Lean Modules

NVIDIA Tensor Core instructions in SpecMMA cover four arithmetic datapaths, formalized alongside shared infrastructure under the `TensorCore.*` module hierarchy:

- **FMA** ([`Arithmetic/FMA.lean`](Arithmetic/FMA.lean)): Chained IEEE 754 binary64 fused multiply-add (`DMMA`), retaining exact radix-$2^{-2148}$ products and addends before nearest-even rounding at each step.
- **T-FDPA — Truncated Fused Dot-Product-Add** ([`Arithmetic/T_FDPA.lean`](Arithmetic/T_FDPA.lean)): Used by `HMMA` and unscaled `QMMA`. Forms exact significand products across a group of $L$ operand pairs, determines the maximum exponent across the products and accumulator $C$ (with architecture-specific zero-term anchor exponents), aligns each term to that shared exponent by truncating toward zero independently, sums the signed fixed-point integers exactly, and encodes the result (`RNE-FP16`, `RZ-FP32`, or `RZ-E8M13`). When $K > L$, groups chain sequentially with intermediate output rounding.
- **ST-FDPA — Scaled T-FDPA** ([`Arithmetic/ST_FDPA.lean`](Arithmetic/ST_FDPA.lean)): Used by block-scaled `QMMA.SF` on RTX Blackwell. Applies tile `UE8M0` scale factors to every product exponent prior to shared-exponent alignment and summation.
- **GST-FDPA — Group-Scaled T-FDPA** ([`Arithmetic/GST_FDPA.lean`](Arithmetic/GST_FDPA.lean)): Used by block-scaled FP4 `OMMA.SF` on RTX Blackwell. Accumulates exact `E2M1` local group sums in units of $2^{-2}$ before multiplying by `UE8M0` or `UE4M3` block scales and aligning across groups (preserving scale exponents under exact local cancellation).

Supporting shared modules:

- [`Basic/Common.lean`](Basic/Common.lean): Format descriptors, tile shapes, `BitVec` lane packing, matrix routing (`RTLGeometry`), and combinational/stage helper lemmas.
- [`Basic/Pipeline.lean`](Basic/Pipeline.lean): Generic `OrderedPipeline` state machine, synchronous reset/bubble semantics, and cycle/transaction refinement theorems.
- [`Arithmetic/FDPACommon.lean`](Arithmetic/FDPACommon.lean): Shared 64-bit FDPA operand and scale decoding (`UE8M0`/`UE4M3`), shared-exponent alignment, rounding, and wide pipeline lemmas.

## Sequential Pipeline Organization

Every `mma_*_seq` module accepts one tile per rising clock edge when `rst = 0` and `in_valid = 1`, drives `d = 0` when `out_valid = 0`, and clears all in-flight requests on synchronous reset (`rst = 1`):

1. **Multi-Stage Intra-FDPA Pipelines (`HMMA`, `QMMA`, `QMMA.SF`, `OMMA.SF`)**:
   Every FDPA unit is pipelined across three internal arithmetic stages:
   - Stage 1: Operand/accumulator decoding, exact product (or local group) formation, and maximum-exponent / special-flag reduction.
   - Stage 2: Shared-exponent toward-zero alignment and signed integer summation.
   - Stage 3: Special-value selection, normalization, and rounding.

   Single-group instructions ($K = L$) emit results 3 rising edges after input capture (`n + 3`). Two-group instructions on Ampere and Ada Lovelace ($K = 2L$, where the second group consumes the rounded accumulator of the first group) pipeline both T-FDPA groups across 6 arithmetic stages, emitting results at `n + 6`.
2. **Cascaded FMA Pipelines (`DMMA` only)**:
   Binary64 `DMMA` instructions register the rounded intermediate accumulator after each IEEE 754 `FMA` step across the $K = 4$ inner-product dimension, emitting results at `n + 4`.
