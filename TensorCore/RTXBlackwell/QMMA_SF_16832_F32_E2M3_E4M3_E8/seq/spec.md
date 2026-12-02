# RTX Blackwell `QMMA.SF.16832.F32.E2M3.E4M3.E8` (Sequential)

The `sm_120` instruction signature is `m16n8k32.kind::mxf8f6f4.block32.f32.e2m3.e4m3.f32.ue8m0`. It computes D (16 × 8)
from A (16 × 32), B (32 × 8), and C (16 × 8) using one ST-FDPA
per result element.

## Data ports

The matrix module `mma_rtxblackwell_qmma_sf_16832_f32_e2m3_e4m3_e8_seq` has inputs `a` 4096 bits, `b` 2048 bits, `c` 4096 bits, `alpha` 128 bits, `beta` 64 bits and output
`d` (4096 bits). The dot module `dpa_rtxblackwell_qmma_sf_16832_f32_e2m3_e4m3_e8_seq` has inputs `a` 256 bits, `b` 256 bits, `c` 32 bits, `alpha` 8 bits, `beta` 8 bits
and output `d` (32 bits), with A and B in increasing inner-index order.

Each bus packs element 0 into the least significant bits. Element i of width W
occupies `[i*W +: W]`. The zero-based A, B, C and D indices are
`r*32+i`, `i*8+s`, `r*8+s` and `r*8+s`.
Here r is a row, s is a column, and i is an inner index.

One pair of eight-bit scales applies to each consecutive block of 32
products. Let j be the block index. The matrix scale indices are
`r*1+j` for alpha and `j*8+s` for beta. The dot and arithmetic
modules take the scale vectors in increasing block order.
A UE8M0 byte b from 0 to 254 represents `2^(b-127)`. Byte 255 encodes NaN.

## Clocked interface

The matrix module adds one-bit inputs `clk`, `rst`, and `in_valid`, and
one-bit output `out_valid`. The dot module adds only `clk`.

## Encodings

| Format | Width | Exponent bits | Fraction bits | Bias |
|---|---:|---:|---:|---:|
| e2m3 | 8 | [4:3] | [2:0] | 1 |
| e4m3 | 8 | [6:3] | [2:0] | 7 |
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

## Pipeline timing

At rising edge n, capture A, B, C, alpha, and beta. At edge n+1, register C
and the scaled product terms in decoded form. At edge n+2, register the signed aligned sum, the
common exponent and the special-value flags. At edge n+3, register the
encoded result. The dot module samples every edge. Its first three outputs
are unspecified and each later result corresponds to inputs sampled three
edges earlier.

The matrix module accepts one request per edge with `in_valid=1` and
`rst=0`. After edge n+3, `out_valid=1` for such a request if reset
stays low through that edge. A low `in_valid` creates a bubble. A high
`rst` at a rising edge clears all valid bits and discards pending requests.
When `out_valid=0`, `d` is zero. Observe outputs after register updates.
The first rising reset edge initializes the observable interface.
