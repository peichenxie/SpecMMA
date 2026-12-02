# RTX Blackwell `DMMA.8x8x4` (Combinational)

The `sm_120` instruction signature is `m8n8k4.f64.f64.f64.f64`.

## Interface

The operation computes D (8 × 8) from A (8 × 4), B (4 × 8),
and C (8 × 8). The RTL is combinational. Observe `d` after the two-state inputs
have settled. Each bus packs its element 0 into the least significant bits.
An element of width W at index i occupies `[i*W +: W]`.

| Module | a bits (f64) | b bits (f64) | c bits (f64) | d bits (f64) |
|---|---:|---:|---:|---:|
| `fma_rtxblackwell_dmma_8x8x4_comb` | 64 | 64 | 64 | 64 |
| `dpa_rtxblackwell_dmma_8x8x4_comb` | 256 | 256 | 64 | 64 |
| `mma_rtxblackwell_dmma_8x8x4_comb` | 2048 | 2048 | 4096 | 4096 |

The first module computes one arithmetic stage. The second computes one full
dot product and takes A and B vectors in increasing K order. In the matrix module,
the element indices are `r*4+i` for A, `i*8+s` for B, and `r*8+s` for C and D,
where `r` is the row, `s` is the column, and `i` is the K index. All indices start at zero.

## Encodings

| Format | Width | Exponent bits | Fraction bits | Bias |
|---|---:|---:|---:|---:|
| f64 | 64 | [62:52] | [51:0] | 1023 |

The most significant bit is the sign. With exponent field `u`, bias `b`, fraction
field `f`, and `p` fraction bits, set `e = max(u, 1) - b`. A finite value is
`(-1)^sign × s × 2^e`, where `s = (1 if u != 0 else 0) + f / 2^p`.
An exponent field of zero covers signed zero and subnormals.
F64 reserves the all-ones exponent for infinity with zero fraction and NaN with nonzero fraction.

To encode a rounded nonzero normal magnitude, let `e` be its base-two exponent.
Store `e + b` in the exponent field and store `(abs(x) / 2^e - 1) × 2^p` in
the fraction field. For a rounded subnormal, use an exponent field of zero and
store `abs(x) × 2^(p - (1 - b))` in the fraction field. Here `x` is the rounded value.

## One FMA stage

Compute the exact real value `x = a × b + c` for finite inputs. The exact product
can exceed the binary64 range before addition. For nonzero x, let
`h = max(floor(log2(abs(x))), -1022)` and `step = 2^(h - 52)`. Round `abs(x)/step`
to the nearest integer, choosing an even integer on a tie, and multiply by step.
A rounded magnitude at least `2^1024` produces signed infinity. Otherwise encode
the rounded magnitude and the sign of x, including when it rounds to zero.
Exact cancellation produces +0.
When the exact product and addend are both zero, the result is -0 only if both
zeros are negative. The product sign is the XOR of its input signs.

A NaN input, infinity times zero, or opposite-signed infinities in the sum yields
quiet NaN `0x7ff8000000000000`. In other cases with an infinite term the result
is the infinity of that term's sign.

## Dot product and MMA

Set `carry[0] = C[r,s]`. For each stage `j` in order from 0 to 3,
use K index `j` from row `r` of A and column `s`
of B. Compute `carry[j+1]` by applying the stage to those operands and
`carry[j]`. Each stage encodes its output before the next stage decodes it as
its accumulator. Output `D[r,s] = carry[4]`.
