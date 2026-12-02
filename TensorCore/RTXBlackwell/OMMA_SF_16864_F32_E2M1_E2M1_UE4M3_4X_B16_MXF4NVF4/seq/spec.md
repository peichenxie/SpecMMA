# RTX Blackwell `OMMA.SF.16864.F32.E2M1.E2M1.UE4M3.4X.B16.MXF4NVF4` (Sequential)

The `sm_120` instruction signature is `m16n8k64.kind::mxf4nvf4.block16.f32.e2m1.e2m1.f32.ue4m3`. It computes D (16 × 8)
from A (16 × 64), B (64 × 8), and C (16 × 8) using one GST-FDPA
per result element.

## Data ports

The matrix module `mma_rtxblackwell_omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4_seq` has inputs `a` 4096 bits, `b` 2048 bits, `c` 4096 bits, `alpha` 512 bits, `beta` 256 bits and output
`d` (4096 bits). The dot module `dpa_rtxblackwell_omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4_seq` has inputs `a` 256 bits, `b` 256 bits, `c` 32 bits, `alpha` 32 bits, `beta` 32 bits
and output `d` (32 bits), with A and B in increasing inner-index order.

Each bus packs element 0 into the least significant bits. Element i of width W
occupies `[i*W +: W]`. The zero-based A, B, C and D indices are
`r*64+i`, `i*8+s`, `r*8+s` and `r*8+s`.
Here r is a row, s is a column, and i is an inner index.

One pair of eight-bit scales applies to each consecutive block of 16
products. Let j be the block index. The matrix scale indices are
`r*4+j` for alpha and `j*8+s` for beta. The dot and arithmetic
modules take the scale vectors in increasing block order.
UE4M3 uses bits [6:0] of the scale byte and ignores bit 7. Its
exponent is in [6:3] with bias 7 and its fraction in [2:0].
With fields u and f, the unsigned significand is `(1 if u != 0 else 0) + f/8`
and the exponent is `max(u,1)-7`. The pair u=15 and f=7 encodes NaN.

## Clocked interface

The matrix module adds one-bit inputs `clk`, `rst`, and `in_valid`, and
one-bit output `out_valid`. The dot module adds only `clk`.

## Encodings

| Format | Width | Exponent bits | Fraction bits | Bias |
|---|---:|---:|---:|---:|
| e2m1 | 4 | [2:1] | [0:0] | 1 |
| f32 | 32 | [30:23] | [22:0] | 127 |

The sign bit is immediately above the exponent field. With exponent field `u`, bias `b`, fraction
field `f`, and `p` fraction bits, set `e = max(u, 1) - b`. A finite value is
`(-1)^sign × s × 2^e`, where `s = (1 if u != 0 else 0) + f / 2^p`.
An exponent field of zero covers signed zero and subnormals.
F32 reserves the all-ones exponent for infinity with zero fraction and NaN with nonzero fraction.
All exponent and fraction fields encode finite values in E2M1.

To encode a rounded nonzero normal magnitude, let `e` be its base-two exponent.
Store `e + b` in the exponent field and store `(abs(x) / 2^e - 1) × 2^p` in
the fraction field. For a rounded subnormal, use an exponent field of zero and
store `abs(x) × 2^(p - (1 - b))` in the fraction field. Here `x` is the rounded value.

## One GST-FDPA stage

1. Divide the 64 products into four consecutive groups of 16. Compute the exact
   signed sum P of each group's products before applying any scale. Multiply P
   by the two unsigned scale significands to get the group's signed significand.
   Use the sum of the two scale exponents as its exponent. If all 16 products
   were zero or either scale was zero, use exponent `-139` instead.
   A zero caused by cancellation retains the sum of the scale exponents.
   Include C as one additional term, using exponent `-139` when C is zero.
2. Let E be the greatest term exponent. For each signed significand `s_i` with
   exponent `e_i`, compute `q_i = trunc(s_i × 2^(35 + e_i - E))`,
   truncating toward zero independently for each term. Sum these integers
   exactly. The resulting finite value is `x = sum(q_i) × 2^(E - 35)`.
3. Encode x using RZ-FP32. For nonzero x, let
   `h = max(floor(log2(abs(x))), -126)` and `step = 2^(h - 23)`.
   Round `abs(x)/step` toward zero and multiply by step. Encode this magnitude
   and the original sign as f32. Use a subnormal encoding below the minimum
   normal magnitude. A rounded magnitude at least `2^128` produces
   signed infinity. The result is +0 whenever x or its rounded magnitude is zero.

A NaN scale or accumulator yields `0x7fffffff`. An infinite accumulator
returns its signed infinity unless a scale is NaN.

## Pipeline timing

At rising edge n, capture A, B, C, alpha, and beta. At edge n+1, register C
and the scaled group terms in decoded form. At edge n+2, register the signed aligned sum, the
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
