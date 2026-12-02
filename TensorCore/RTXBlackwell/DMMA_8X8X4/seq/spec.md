# RTX Blackwell `DMMA.8x8x4` (Sequential)

The `sm_120` instruction signature is `m8n8k4.f64.f64.f64.f64`.

## Interface

Top-level module: `mma_rtxblackwell_dmma_8x8x4_seq`.

| Port | Direction | Width in bits | Meaning |
|---|---|---:|---|
| `clk` | Input | 1 | Rising-edge clock |
| `rst` | Input | 1 | Active-high synchronous reset |
| `in_valid` | Input | 1 | Input tile is valid |
| `a` | Input | 2048 | A (8 × 4), f64 elements |
| `b` | Input | 2048 | B (4 × 8), f64 elements |
| `c` | Input | 4096 | C (8 × 8), f64 elements |
| `out_valid` | Output | 1 | Output tile is valid |
| `d` | Output | 4096 | D (8 × 8), f64 elements |

Element zero occupies the least significant bits of its bus. An element of
width W at index i occupies `[i*W +: W]`. The zero-based indices for A, B,
C and D are respectively `r*4+i`, `i*8+s`, `r*8+s`, and `r*8+s`.
Here r is the row, s is the column, and i is the inner-product index.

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

## Ordered pipeline

At rising edge n, capture A, B and C for each valid request with `rst=0`.
For every result element, start with the corresponding C element as the carry.
Arithmetic stage j, for j from 0 to 3, applies one FMA to the carry
and K index `j` from the captured row
of A and column of B. Register the encoded carry at rising edge `n+j+1`.
The next stage uses that carry, preserving the stage's rounding.

The final result is visible just after edge `n+4` with `out_valid=1` if
reset stays low at the intervening edges, including the output edge. A new
request can be accepted at every edge. `in_valid=0` creates an output bubble.
When `out_valid=0`, `d` is zero.

A rising edge with `rst=1` flushes pending requests and establishes the empty
observable state, with both outputs zero. The first rising reset edge
initializes the observable interface. The contract covers two-state values
sampled at the rising edge and outputs observed after the register updates.

The `dpa_rtxblackwell_dmma_8x8x4_seq` module supplies one element of this pipeline. Its
`a` and `b` ports are one row and one column in increasing K order
(256 and 256 bits). The `c` and `d` ports are 64 and 64 bits.
It samples every rising edge. Outputs for its first 4 sampled edges are
unspecified. Each subsequent output is the dot product sampled 4 edges earlier.
