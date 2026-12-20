# The Matsaev (1971) conjecture is false for every p ≠ 2

**Author:** Dave Goel (ORCID: [0009-0008-7568-1943](https://orcid.org/0009-0008-7568-1943))  
**Current Version (Focused Preprint):** v3 (December 20, 2026; Lean wording standardized, mathematics and cited `v2.00` supporting-materials proof unchanged; Lean files on `main` unchanged from `v2.01`)  
**First Version:** October 28, 2026 (v2.00, October 28, 2026, 11:53 UTC; v2.10, November 10, 2026, 16:03 UTC; v2.20, November 10, 2026, 16:10 UTC; v2.30, November 16, 2026, 19:37 UTC)  
**Preprint (Zenodo, latest version):** [https://doi.org/10.5281/zenodo.23691821](https://doi.org/10.5281/zenodo.23691821)  
**Preprint (Zenodo, v3):** [https://doi.org/10.5281/zenodo.25462907](https://doi.org/10.5281/zenodo.25462907)  
**Prior Zenodo Editions:** [v2.30](https://doi.org/10.5281/zenodo.24290031) · [v2.20](https://doi.org/10.5281/zenodo.24115115) · [v2.10](https://doi.org/10.5281/zenodo.24114983) · [v2.00](https://doi.org/10.5281/zenodo.23691822) · **Hexagon:** [https://hexagonmath.org/2611.00547](https://hexagonmath.org/2611.00547)  
**Expanded Version (with further results):** [https://doi.org/10.5281/zenodo.23691816](https://doi.org/10.5281/zenodo.23691816)  
**Lean 4 Formalization (76 declarations, tag `matsaev-1971-conjecture-v2.00`):** [https://github.com/david44hello/papers_supporting_materials/tree/matsaev-1971-conjecture-v2.00/matsaev-1971-conjecture/lean](https://github.com/david44hello/papers_supporting_materials/tree/matsaev-1971-conjecture-v2.00/matsaev-1971-conjecture/lean)  
**Registered Lean 4 Snapshot (tag `v2.01`, 8 selected statements):** [https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/v2.01/lean](https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/v2.01/lean)  
**Palomar Registration (8 selected statements on tag `v2.01`):** [https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000019&version=1](https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000019&version=1)  
**Cryptographic Timestamps:** [https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/main/timestamps](https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/main/timestamps)

## Summary

The Matsaev (1971) conjecture asserts that for 1 < p < ∞, every contraction T on an L^p space and every polynomial P satisfy ||P(T)|| <= ||P(S)||, where S is the right shift on l^p(N); for p = 2 this is von Neumann's inequality. Drury (2011) disproved it for p = 4, and hence by duality for p = 4/3, with a computer-assisted example. We prove that the conjecture fails for every p in (1, ∞) \ {2}, even with T a real 2x2 matrix and P a real quadratic polynomial, using an explicit Bellman function for p > 2 and duality for 1 < p < 2. In the other direction, the conjecture holds for every quadratic polynomial whose constant and leading coefficients have equal modulus.

## Lean 4 Formalization

These results are verified in Lean 4 using only Lean's three standard axioms, checked with `lake comparator` using `nanoda 0.4.32`, and registered on Palomar at [PALOMAR-2026-11-29-000019 (v1)](https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000019&version=1) for eight selected statements.

- **Full 76-declaration comparison (tag `matsaev-1971-conjecture-v2.00` in `david44hello/papers_supporting_materials`):** [matsaev-1971-conjecture/lean](https://github.com/david44hello/papers_supporting_materials/tree/matsaev-1971-conjecture-v2.00/matsaev-1971-conjecture/lean) — the standalone `lake comparator` comparison using `nanoda 0.4.32` covers all 76 declarations in the v2.00 supporting materials, proved unconditionally from Lean's three standard axioms with zero custom axioms.
- **Registered 8-statement snapshot (tag `v2.01` in this repository):** [tree/v2.01/lean](https://github.com/david44hello/paper_matsaev-1971-conjecture/tree/v2.01/lean) — the eight statements registered on Palomar cover the failure of the conjecture, Theorem A and its two explicit forms, the complex norm identity in Theorem 3.6, Theorem B, Corollary 5.1, and Remark 5.2.

## Contents

- `paper/Goel_Matsaev_1971_conjecture_is_false_v3.pdf` — Focused preprint (v3, 13 pages; mathematics unchanged from v2.30).
- `paper/Goel_Matsaev_1971_conjecture_is_false_v3.tex` and `paper/fig_matsaev_*.tex` — Complete LaTeX source and TikZ figures.
- `lean/` — Unconditional Lean 4 formalization packaged for Palomar (unchanged from tag `v2.01`; see `lean/README.md` for verification instructions). The original 76-declaration v2.00 proof release cited in the paper is preserved unchanged in `david44hello/papers_supporting_materials` at tag `matsaev-1971-conjecture-v2.00`.
- `SHA256SUMS` — SHA-256 checksums of all release files on this commit.

## Rights

- **Manuscript (`paper/`):** Copyright (C) Dave Goel 2026. All rights reserved.
- **Lean 4 formalization (`lean/`):** Copyright (C) Dave Goel 2026. Licensed under the Apache License 2.0; see [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE).

<!-- TIMESTAMP_PROOFS_START -->
## Cryptographic Timestamp Proofs

Independent RFC 3161 and OpenTimestamps (Bitcoin blockchain) cryptographic timestamp proofs for each public release:

- **`v3`** — [`timestamps/v3/TIMESTAMP_PROOF.md`](timestamps/v3/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v3/SHA256SUMS.txt`](timestamps/v3/SHA256SUMS.txt) (53 files: PDF, source archive, lean/) | RFC 3161 (DigiCert): `2026-12-20 20:59:57 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #980983** (`2026-12-20 21:32:39 UTC`)

Each proof certifies its own signed `timestamps/<version>/SHA256SUMS.txt` manifest (distinct from any repository root `SHA256SUMS` file), listing the exact files covered by that release timestamp.

*Verify independently:* drag any `.ots` file together with its certified file onto [opentimestamps.org](https://opentimestamps.org), or verify any `.tsr` file with `openssl ts -verify`.
<!-- TIMESTAMP_PROOFS_END -->
