# Ada Lovelace `QMMA.16832.F32.E4M3.E5M2` (Combinational)

The `sm_89` instruction signature is `m16n8k32.f32.e4m3.e5m2.f32`.

## Interface

The operation computes D (16 × 8) from A (16 × 32), B (32 × 8),
and C (16 × 8). The RTL is combinational. Observe `d` after the two-state inputs
have settled. Each bus packs its element 0 into the least significant bits.
An element of width W at index i occupies `[i*W +: W]`.

| Module | a bits (e4m3) | b bits (e5m2) | c bits (f32) | d bits (f32) |
|---|---:|---:|---:|---:|
| `fdpa_adalovelace_qmma_16832_f32_e4m3_e5m2_comb` | 128 | 128 | 32 | 32 |
| `dpa_adalovelace_qmma_16832_f32_e4m3_e5m2_comb` | 256 | 256 | 32 | 32 |
| `mma_adalovelace_qmma_16832_f32_e4m3_e5m2_comb` | 4096 | 2048 | 4096 | 4096 |

The first module computes one arithmetic stage. The second computes one full
dot product and takes A and B vectors in increasing K order. In the matrix module,
the element indices are `r*32+i` for A, `i*8+s` for B, and `r*8+s` for C and D,
where `r` is the row, `s` is the column, and `i` is the K index. All indices start at zero.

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

## Dot product and MMA

Set `carry[0] = C[r,s]`. For each stage `j` in order from 0 to 1,
use K indices `j*16` through `(j+1)*16-1` from row `r` of A and column `s`
of B. Compute `carry[j+1]` by applying the stage to those operands and
`carry[j]`. Each stage encodes its output before the next stage decodes it as
its accumulator. Output `D[r,s] = carry[2]`.
