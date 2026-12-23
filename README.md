# The Matsaev (1971) conjecture fully settled: false for every p ≠ 2

**Author:** Dave Goel (ORCID: [0009-0008-7568-1943](https://orcid.org/0009-0008-7568-1943))  
**Version:** v5  
**Permanent record:** https://mathpreprints.org/CFUSL.LAJYT  
**Preprint (Zenodo, latest version):** [https://doi.org/10.5281/zenodo.23691821](https://doi.org/10.5281/zenodo.23691821)  
**Preprint (Zenodo, v5):** [https://doi.org/10.5281/zenodo.25554002](https://doi.org/10.5281/zenodo.25554002)  
**Preprint (Zenodo, v4):** [https://doi.org/10.5281/zenodo.25532738](https://doi.org/10.5281/zenodo.25532738)  
**Preprint (Zenodo, v3):** [https://doi.org/10.5281/zenodo.25462907](https://doi.org/10.5281/zenodo.25462907)  
**Prior Zenodo Editions:** [v2.30](https://doi.org/10.5281/zenodo.24290031) · [v2.20](https://doi.org/10.5281/zenodo.24115115) · [v2.10](https://doi.org/10.5281/zenodo.24114983) · [v2.00](https://doi.org/10.5281/zenodo.23691822) · **Hexagon:** [https://hexagonmath.org/2611.00547](https://hexagonmath.org/2611.00547)  
**Expanded Version (with further results):** [https://doi.org/10.5281/zenodo.23691816](https://doi.org/10.5281/zenodo.23691816)  
**Lean 4 Formalization (76 declarations, tag `matsaev-1971-conjecture-v2.00`):** [https://github.com/david44hello/papers_supporting_materials/tree/matsaev-1971-conjecture-v2.00/matsaev-1971-conjecture/lean](https://github.com/david44hello/papers_supporting_materials/tree/matsaev-1971-conjecture-v2.00/matsaev-1971-conjecture/lean)  
**Registered Lean 4 Snapshot (tag `v2.01`, 8 selected statements):** [https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/v2.01/lean](https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/v2.01/lean)  
**Palomar Registration (8 selected statements on tag `v2.01`):** [https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000019&version=1](https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000019&version=1)  
**Cryptographic Timestamps:** [https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/main/timestamps](https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/main/timestamps)

## Summary

Von Neumann's inequality says that ||P(T)|| <= ||P(S)|| for every contraction T on a Hilbert space and every polynomial P, where S is the shift on l^2. Matsaev (1971) conjectured that the same bound holds on L^p spaces, 1 < p < ∞, with the shift on l^p. Drury (2011) disproved the conjecture for p = 4 (and hence, by duality, for p = 4/3) with a computer-assisted example. We prove that it is false for every p ≠ 2, and this settles it for all exponents. In our counterexamples, P is a real quadratic and T is a rotation of the plane by slightly more than a right angle, scaled down to a contraction. At the heart of the argument, we prove that for these P the norm of P(S) equals the norm of P(J), where J is the rotation by a right angle. The proof uses a Bellman function, which reduces an inequality for infinite sequences to one for three consecutive terms. In the positive direction, we prove Matsaev's inequality for every quadratic whose constant and leading coefficients have equal modulus.

## Lean 4 Verification

Lean 4 source: https://github.com/david44hello/papers_supporting_materials/tree/matsaev-1971-conjecture-v2.00/matsaev-1971-conjecture/lean (checked with `lake comparator` using `nanoda` 0.4.32; Palomar entry `PALOMAR-2026-11-29-000019` v1 at https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000019&version=1 registers 8 selected statements, including Theorems A and B and Corollary 5.1, on tag https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/v2.01/lean ). All 76 checked statements (covering Theorems A and B and every numbered theorem, lemma, corollary, and remark of the paper) are proved unconditionally using only Lean's three standard axioms.

## Contents

- `paper/Goel_Matsaev_1971_conjecture_fully_settled_v5.pdf` — Focused preprint (v5, 14 pages).
- `paper/Goel_Matsaev_1971_conjecture_fully_settled_v5.tex` and `paper/fig_matsaev_*.tex` — Complete LaTeX source and TikZ figures.
- `lean/` — Unconditional Lean 4 formalization packaged for Palomar (unchanged from tag `v2.01`; see `lean/README.md` for verification instructions). The original 76-declaration v2.00 proof release cited in the paper is preserved unchanged in `david44hello/papers_supporting_materials` at tag `matsaev-1971-conjecture-v2.00`.
- `SHA256SUMS` — SHA-256 checksums of all release files on this commit.

## Rights

- **Manuscript (`paper/`):** Copyright (C) Dave Goel 2026. All rights reserved.
- **Lean 4 formalization (`lean/`):** Copyright (C) Dave Goel 2026. Licensed under the Apache License 2.0; see [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE).

<!-- TIMESTAMP_PROOFS_START -->
## Cryptographic Timestamp Proofs

Independent RFC 3161 and OpenTimestamps (Bitcoin blockchain) cryptographic timestamp proofs for each public release:

- **`v3`** — [`timestamps/v3/TIMESTAMP_PROOF.md`](timestamps/v3/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v3/SHA256SUMS.txt`](timestamps/v3/SHA256SUMS.txt) (53 files: PDF, source archive, lean/) | RFC 3161 (DigiCert): `2026-12-20 20:59:57 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #980983** (`2026-12-20 21:32:39 UTC`)
- **`v4`** — [`timestamps/v4/TIMESTAMP_PROOF.md`](timestamps/v4/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v4/SHA256SUMS.txt`](timestamps/v4/SHA256SUMS.txt) (3 files: PDF, TeX source, source archive) | RFC 3161 (DigiCert): `2026-12-22 15:43:53 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #981189** (`2026-12-22 15:48:42 UTC`)
- **`v5`** — [`timestamps/v5/TIMESTAMP_PROOF.md`](timestamps/v5/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v5/SHA256SUMS.txt`](timestamps/v5/SHA256SUMS.txt) (3 files: PDF, TeX source, source archive) | RFC 3161 (DigiCert): `2026-12-23 05:59:22 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #981282** (`2026-12-23 07:00:14 UTC`)

Each proof certifies its own signed `timestamps/<version>/SHA256SUMS.txt` manifest (distinct from any repository root `SHA256SUMS` file), listing the exact files covered by that release timestamp.

*Verify independently:* drag any `.ots` file together with its certified file onto [opentimestamps.org](https://opentimestamps.org), or verify any `.tsr` file with `openssl ts -verify`.
<!-- TIMESTAMP_PROOFS_END -->
