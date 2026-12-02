# Ada Lovelace `QMMA.16832.F32.E4M3.E5M2` (Sequential)

The `sm_89` instruction signature is `m16n8k32.f32.e4m3.e5m2.f32`.

## Interface

Top-level module: `mma_adalovelace_qmma_16832_f32_e4m3_e5m2_seq`.

| Port | Direction | Width in bits | Meaning |
|---|---|---:|---|
| `clk` | Input | 1 | Rising-edge clock |
| `rst` | Input | 1 | Active-high synchronous reset |
| `in_valid` | Input | 1 | Input tile is valid |
| `a` | Input | 4096 | A (16 × 32), e4m3 elements |
| `b` | Input | 2048 | B (32 × 8), e5m2 elements |
| `c` | Input | 4096 | C (16 × 8), f32 elements |
| `out_valid` | Output | 1 | Output tile is valid |
| `d` | Output | 4096 | D (16 × 8), f32 elements |

Each packed bus has its element 0 in the least significant bits. An element of
width W at index i occupies `[i*W +: W]`. The element indices are `r*32+i` for A,
`i*8+s` for B, and `r*8+s` for C and D. Here `r` is the row, `s` is the column,
and `i` is the inner-product index. All indices start at zero.

Each `D[r,s]` chains two `16`-element T-FDPA groups: Group 0 reduces K indices
`0` through `15` with accumulator `C[r,s]` into an encoded `f32` intermediate carry,
and Group 1 reduces K indices `16` through `31` with that carry to produce `D[r,s]`.

## Encodings

| Format | Width | Exponent bits | Fraction bits | Bias |
|---|---:|---:|---:|---:|
| e4m3 | 8 | [6:3] | [2:0] | 7 |
| e5m2 | 8 | [6:2] | [1:0] | 15 |
| f32 | 32 | [30:23] | [22:0] | 127 |

The most significant bit is the sign. With exponent field `u`, bias `b`, fraction
field `f`, and `p` fraction bits, set `e = max(u, 1) - b`. A finite value is
`(-1)^sign × s × 2^e`, where `s = (1 if u != 0 else 0) + f / 2^p`.
An exponent field of zero covers signed zero and subnormals.
E4M3 encodes NaN at exponent 15, fraction 7. The other fractions at
exponent 15 are finite.
E5M2 and F32 reserve the all-ones exponent for infinity with zero fraction and NaN with nonzero fraction.

To encode a rounded nonzero normal magnitude, let `e` be its base-two exponent.
Store `e + b` in the exponent field and store `(abs(x) / 2^e - 1) × 2^p` in
the fraction field. For a rounded subnormal, use an exponent field of zero and
store `abs(x) × 2^(p - (1 - b))` in the fraction field. Here `x` is the rounded value.

## One T-FDPA stage

1. Form 16 exact significand products. Each has the exponent sum of its operands
   and the sign XOR of its operands. Use this exponent sum even if the magnitude
   of the product significand is at least two. Include the accumulator as one
   additional term. Assign exponent `-132` to each exact zero term.
2. Let E be the greatest term exponent. For each signed significand `s_i` with
   exponent `e_i`, compute `q_i = trunc(s_i × 2^(13 + e_i - E))`,
   truncating toward zero independently for each term. Sum these integers
   exactly. The resulting finite value is `x = sum(q_i) × 2^(E - 13)`.
3. Encode x using RZ-E8M13. For nonzero x, let
   `h = max(floor(log2(abs(x))), -126)` and `step = 2^(h - 13)`.
   Round `abs(x)/step` toward zero and multiply by step. Encode this magnitude
   and the original sign as f32. Use a subnormal encoding below the minimum
   normal magnitude. A rounded magnitude at least `2^128` produces
   signed infinity. The ten low output fraction bits are zero. The result is +0 whenever x or its rounded magnitude is zero.

A NaN input, infinity times zero, or opposite-signed infinities among the terms
yields `0x7fffffff`. Other infinite terms return the infinity of the corresponding
sign. Finite products stay finite during formation and alignment, so an
overrange finite product can cancel within the stage.

## Pipeline timing

The module accepts A, B, and C into input registers at any rising edge `n` with
`rst=0` and `in_valid=1`. Each of the two T-FDPA groups is pipelined across three
internal arithmetic stages, while Group 1's operand slices advance through
matching skew registers alongside Group 0.

| Rising edge | Registered data for the request |
|---|---|
| `n+1` | Group 0 unrounded product terms, C term, shared maximum exponent, and flags; Group 1 operands (skew stage 0) |
| `n+2` | Group 0 aligned integer sum, shared exponent, and flags; Group 1 operands (skew stage 1) |
| `n+3` | Group 0 rounded `f32` carry; Group 1 operands (skew stage 2) |
| `n+4` | Group 1 unrounded product terms, Group 0 carry term, shared maximum exponent, and flags |
| `n+5` | Group 1 aligned integer sum, shared exponent, and flags |
| `n+6` | Final `F32` result after special-value selection and rounding |

A request accepted at edge `n` appears on `d` with `out_valid=1` just after edge
`n+6` if `rst=0` at all six following edges. The module can accept a new
request every edge. An edge with `in_valid=0` inserts an output bubble six
edges later. Whenever `out_valid=0`, the module drives zero on `d`.

At a rising edge with `rst=1`, the module discards all pending requests, clears
`out_valid` and `d`, and starts from an empty pipeline. The first rising edge
with `rst=1` establishes the initial observable state. Sample inputs at the
rising edge and observe `out_valid` and `d` after the register updates. The
contract covers two-state signal values.

## Clocked DPA and FDPA interfaces

`dpa_adalovelace_qmma_16832_f32_e4m3_e5m2_seq` supplies one full `32`-element dot product of this pipeline with rising-edge `clk`,
`a` (256 bits), `b` (256 bits), `c` (32 bits), and `d` (32 bits). It samples every rising edge;
its first five sampled edges have unspecified outputs, and each subsequent output is the dot product sampled
five edges earlier (`n+5`). `fdpa_adalovelace_qmma_16832_f32_e4m3_e5m2_seq` exposes one `16`-element three-stage T-FDPA group with `a`
(128 bits), `b` (128 bits), `c` (32 bits), and `d` (32 bits), emitting each sampled stage
result after edge `n+2`.
