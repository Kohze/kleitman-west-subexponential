# A subexponential algorithm for the Kleitman–West problem

**Robin Gounder** (Vaionex Corporation) and **Samuel Schmidt** (Vaionex Corporation and Cornell University)  
Research preprint · 30 December 2026 · [v1.1.0](https://github.com/Kohze/kleitman-west-subexponential/releases/tag/v1.1.0) · [Correspondence](mailto:robin@vaionex.com)

[PDF](https://github.com/Kohze/kleitman-west-subexponential/releases/download/v1.1.0/A-Subexponential-Algorithm-for-the-Kleitman-West-Problem.pdf) · [LaTeX](https://github.com/Kohze/kleitman-west-subexponential/blob/v1.1.0/A-Subexponential-Algorithm-for-the-Kleitman-West-Problem.tex) · [BibTeX](https://github.com/Kohze/kleitman-west-subexponential/blob/v1.1.0/A-Subexponential-Algorithm-for-the-Kleitman-West-Problem.bib) · [Download all files](https://github.com/Kohze/kleitman-west-subexponential/releases/download/v1.1.0/A-Subexponential-Algorithm-for-the-Kleitman-West-Problem-source.zip)

A bound on the number of maximal members of every shifted optimum gives a subexponential search at fixed rank.

The asymptotic threshold is ineffective. The paper depends on companion arguments on dense and near-complete families, all awaiting independent review.

## Changes in v1.1.0

Updates the references for localization and the diagram argument used by the search. [Previous edition](https://github.com/Kohze/kleitman-west-subexponential/releases/tag/v1.0.0).

## Formal checks

The checks cover the gap and margin inequalities and selected algebra. The structural and asymptotic arguments remain on paper.

[Frontiers.lean](https://github.com/Kohze/kleitman-west-subexponential/blob/v1.1.0/lean/Frontiers.lean) (17)

The [Lean log](https://github.com/Kohze/kleitman-west-subexponential/blob/v1.1.0/evidence/lean.txt) records 17 axiom reports, module source hashes and the kernel replay. The formalized declarations cover selected steps.

## Reproduce the checks

First check the unmodified source archive from its top-level directory with `python -B verify.py`. This verifies the manifest and the recorded reports. Use a fresh copy for the remaining commands because some regenerate files. Use Python 3.11 with assertions enabled. The numerical checks use only the standard library.

```text
python -B checks/frontiers.py
```

The program enumerates antichains, verifies witnesses by counting common sets, and compares all sizes on 26 small graphs with the supplied table. Use `python -B checks/frontiers.py --solve 9 4` for an individual graph.

To repeat the kernel replay, use Lean 4.34.1 with a [built Mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612) including dependencies in .lake/packages. The optional argument `--prefix` accepts the Lean installation directory containing bin.

```text
python -B checks/replay.py --mathlib PATH_TO_BUILT_MATHLIB
```

## Build the paper

Run the following command three times with a TeX installation including newtx and microtype.

```text
pdflatex -interaction=nonstopmode -halt-on-error A-Subexponential-Algorithm-for-the-Kleitman-West-Problem.tex
```

## Generative AI disclosure

OpenAI Codex contributed substantially to the mathematical development, checking, literature search, writing, formalization and numerical tests. This preprint awaits independent mathematical and author review.
