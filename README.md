
[![DOI](https://zenodo.org/badge/github/1483359936.svg)](https://doi.org/10.5281/zenodo.24917719)


*This document was written by AI*
# n-Polar Numbers: Bilal's Interpretation

Why are there only two directions? Why not three? This project explores whether a one-dimensional number system with n directions (poles) can be consistent. Instead of the sign ±, it uses poles $W_0, \dots, W_{n-1}$; for $n=2$ it recovers the classical integers.

The name "Bilal's interpretation" reflects that this multi-polar addition is not the only possible definition. This system is not the complex numbers or the roots of $x^n-1$: its multiplication has the same structure as $\mathbb{Z}/n$, but its addition is different.

## Status (6 Dec 2026)

Work in progress. Unresolved problems are not hidden; see `00_6_12_26_rezonans.md`.

- Integers: defined (`tam.md`)
- Rationals: defined, well-definedness proofs still to be written
- Complex extension ($i^3=W_1$): draft
- Exponentiation $a^{bW_j}$: unresolved

## Files

| File | Contents |
|---|---|
| `motivasyon.md` | The question that started the project and design decisions |
| `dogal.md` | Natural numbers (set theory) |
| `tam.md` | Classical and $\mathbb{P}_n$ integers |
| `5_12_26_karmaşıklı_marmaşıklı.md` | Complex extension draft |
| `00_6_12_26_rezonans.md` | Open exponentiation problem and experiment results |
| `polar*.cpp`, `polar.hpp`, `main.cpp` | C++ prototype (`POLAR<N>`), draft |

The documents are written in Turkish.

## Earlier project

[TRI-POLARED-NUMBERS](https://github.com/WEEIIR/TRI-POLARED-NUMBERS): the first, 3-polar version (TRIW, TRIFLOAT32).

## License

Code: Apache 2.0 (see `LICENSE`).

## Citation

Bilal Tetik
