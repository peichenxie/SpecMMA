# RTX Blackwell `QMMA.SF.16832.F32.E4M3.E2M3.E8` (Combinational)

The `sm_120` instruction signature is `m16n8k32.kind::mxf8f6f4.block32.f32.e4m3.e2m3.f32.ue8m0`. It computes D (16 × 8)
from A (16 × 32), B (32 × 8), and C (16 × 8) using one ST-FDPA
per result element.

## Data ports

The matrix module `mma_rtxblackwell_qmma_sf_16832_f32_e4m3_e2m3_e8_comb` has inputs `a` 4096 bits, `b` 2048 bits, `c` 4096 bits, `alpha` 128 bits, `beta` 64 bits and output
`d` (4096 bits). The dot module `dpa_rtxblackwell_qmma_sf_16832_f32_e4m3_e2m3_e8_comb` has inputs `a` 256 bits, `b` 256 bits, `c` 32 bits, `alpha` 8 bits, `beta` 8 bits
and output `d` (32 bits), with A and B in increasing inner-index order.
The arithmetic module `st_fdpa_rtxblackwell_qmma_sf_16832_f32_e4m3_e2m3_e8_comb` exposes the same ports as the dot module.
Observe `d` after the two-state inputs settle.

Each bus packs element 0 into the least significant bits. Element i of width W
occupies `[i*W +: W]`. The zero-based A, B, C and D indices are
`r*32+i`, `i*8+s`, `r*8+s` and `r*8+s`.
Here r is a row, s is a column, and i is an inner index.

One pair of eight-bit scales applies to each consecutive block of 32
products. Let j be the block index. The matrix scale indices are
`r*1+j` for alpha and `j*8+s` for beta. The dot and arithmetic
modules take the scale vectors in increasing block order.
A UE8M0 byte b from 0 to 254 represents `2^(b-127)`. Byte 255 encodes NaN.

## Encodings

| Format | Width | Exponent bits | Fraction bits | Bias |
|---|---:|---:|---:|---:|
| e4m3 | 8 | [6:3] | [2:0] | 7 |
| e2m3 | 8 | [4:3] | [2:0] | 1 |
| f32 | 32 | [30:23] | [22:0] | 127 |

The sign bit is immediately above the exponent field. With exponent field `u`, bias `b`, fraction
field `f`, and `p` fraction bits, set `e = max(u, 1) - b`. A finite value is
`(-1)^sign × s × 2^e`, where `s = (1 if u != 0 else 0) + f / 2^p`.
An exponent field of zero covers signed zero and subnormals.
E4M3 encodes NaN at exponent 15, fraction 7. The other fractions at
exponent 15 are finite.
F32 reserves the all-ones exponent for infinity with zero fraction and NaN with nonzero fraction.
All exponent and fraction fields encode finite values in E2M3.
For E2M3, ignore the two upper padding bits of each byte.

To encode a rounded nonzero normal magnitude, let `e` be its base-two exponent.
Store `e + b` in the exponent field and store `(abs(x) / 2^e - 1) × 2^p` in
the fraction field. For a rounded subnormal, use an exponent field of zero and
store `abs(x) × 2^(p - (1 - b))` in the fraction field. Here `x` is the rounded value.

## One ST-FDPA stage

1. Form 32 exact significand products. Each has the exponent sum of its operands
   and the sign XOR of its operands. Add the alpha and beta scale exponents
   to every product exponent. A NaN scale yields NaN. Use this exponent sum even if the magnitude
   of the product significand is at least two. Include the accumulator as one
   additional term. Assign exponent `-133` to each exact zero term.
2. Let E be the greatest term exponent. For each signed significand `s_i` with
   exponent `e_i`, compute `q_i = trunc(s_i × 2^(25 + e_i - E))`,
   truncating toward zero independently for each term. Sum these integers
   exactly. The resulting finite value is `x = sum(q_i) × 2^(E - 25)`.
3. Encode x using RZ-FP32. For nonzero x, let
   `h = max(floor(log2(abs(x))), -126)` and `step = 2^(h - 23)`.
   Round `abs(x)/step` toward zero and multiply by step. Encode this magnitude
   and the original sign as f32. Use a subnormal encoding below the minimum
   normal magnitude. A rounded magnitude at least `2^128` produces
   signed infinity. The result is +0 whenever x or its rounded magnitude is zero.

A NaN input, infinity times zero, or opposite-signed infinities among the terms
yields `0x7fffffff`. Other infinite terms return the infinity of the corresponding
sign. Finite products stay finite during formation and alignment, so an
overrange finite product can cancel within the stage.
