# SpecMMA: Formally Verified Reference RTL for GPU Matrix Multiply-Accumulate Instructions

**SpecMMA** is an open-source collection of bit-exact, formally verified reference SystemVerilog RTL implementations and machine-checked Lean 4 refinement proofs for floating-point GPU matrix multiply-accumulate ($D = A \times B + C$) instructions.

## Supported Architectures

| Architecture | Target | Instructions | Formats |
|---|---|---|---|
| [Volta](TensorCore/Volta) | `sm_70` | HMMA | FP16 |
| [Turing](TensorCore/Turing) | `sm_75` | HMMA | FP16 |
| [Ampere](TensorCore/Ampere) | `sm_80` | HMMA, DMMA | FP16, BF16, TF32, FP64 |
| [Ada Lovelace](TensorCore/AdaLovelace) | `sm_89` | HMMA, QMMA, DMMA | E4M3, E5M2, FP16, BF16, TF32, FP64 |
| [RTX Blackwell](TensorCore/RTXBlackwell) | `sm_120` | HMMA, QMMA, QMMA.SF, OMMA.SF, DMMA | E2M1, E2M3, E3M2, E4M3, E5M2, FP16, BF16, TF32, FP64 |

See [`TensorCore/README.md`](TensorCore/README.md) for arithmetic datapaths, per-instruction interfaces, shared Lean modules, and pipeline organization.

## Methodology

Vendor ISA manuals specify matrix dimensions and nominal types for GPU MMA instructions, but leave microarchitectural numerical behaviors underspecified—including internal alignment precision, intermediate truncation, rounding modes, special-value propagation, and block-scaling rules.

SpecMMA combines empirical numerical characterization with formal hardware verification:

1. **Clarified Specifications (`spec.md`, `spec.lean`)**: Instruction semantics are grounded in bit-accurate models from [MMA-Sim](https://github.com/microsoft/MMA-Sim) ([arXiv:2511.10909](https://arxiv.org/abs/2511.10909)). Each instruction variant includes a self-contained English specification (`spec.md`) and an executable Lean 4 specification (`spec.lean`).
2. **Standalone Reference RTL & Circuit Import (`rtl.sv`, `leanrtl.lean`)**: Every instruction provides standalone, synthesizable SystemVerilog for both a combinational datapath (`comb/rtl.sv`) and a pipelined sequential design (`seq/rtl.sv`) with synchronous reset and valid-handshake control. Using [LeanHardware](https://github.com/hkust-zhiyao/LeanHardware), RTL designs are translated into Lean 4 circuit semantics (`LeanRTL`) and checked for equivalence.
3. **Machine-Checked Refinement Proofs (`proof.lean`)**: Lean 4 theorems establish:
   - *Combinational refinement*: Bit-exact equivalence between `leanrtl.lean` and `spec.lean` over all two-state inputs at the stage, dot-product, and matrix-tile interfaces.
   - *Sequential refinement*: Cycle-accurate output trace equivalence and transaction-level refinement across arbitrary input sequences and intermediate resets following an initial synchronous reset edge.

## Building & Verifying Proofs

### Prerequisites

- **Lean 4** (`leanprover/lean4:v4.29.0`, pinned in [`lean-toolchain`](lean-toolchain))
- **[LeanHardware](https://github.com/hkust-zhiyao/LeanHardware)**: Provides the `LeanHardware` Lake package, `LeanRTL.Core.Semantics` (`method/stage2/framework`), and RTL-to-Lean parser (`method/stage2/v2lean`). Fetched automatically by Lake from GitHub, or configured from a local checkout via `-R -KleanHardware=/path/to/LeanHardware`

### Check Proofs

From the repository root:

```bash
lake update
lake build
```

To build against a local `LeanHardware` checkout instead:

```bash
lake -R -KleanHardware=/absolute/path/to/LeanHardware update
lake build
```

Individual shared modules or instruction proofs can also be built directly:

```bash
lake build TensorCore.Arithmetic.T_FDPA
lake build TensorCore.AdaLovelace.QMMA_16832_F32_E4M3_E5M2.seq.proof
```

### Using the Reference SystemVerilog

Each `rtl.sv` file is standalone SystemVerilog with no external `include` or package dependencies. Top-level module names, port widths, element packing rules, and pipeline timing are documented in the accompanying `spec.md`.

## References

- **MMA-Sim**: Peichen Xie *et al.*, *"Bit-Accurate Modeling of GPU Matrix Multiply-Accumulate Units: Demystifying Numerical Discrepancy and Accuracy,"* [Paper](https://arxiv.org/abs/2511.10909) · [microsoft/MMA-Sim](https://github.com/microsoft/MMA-Sim)
- **LeanHardware**: Wenji Fang *et al.*, *"LeanHardware: Bringing Formal Assurance to Vibe Hardware Development from Intent to RTL via Lean 4,"* [Paper](https://arxiv.org/abs/2612.05355) · [Project Website](https://hkust-zhiyao.github.io/LeanHardware/) · [Source Code](https://github.com/hkust-zhiyao/LeanHardware)

## License

Released under the [MIT License](LICENSE).
