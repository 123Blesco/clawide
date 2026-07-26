# Handoff -- P2.2 -- after A010/A011

## State in nine lines

[CITED] Lu--Zhandry already prove the specialized base-row/root-list/check simulation and ordinary AGM scope.
[PROVED] A003 handles representation-uniform standard-oracle reductions.
[PROVED] A004/A005 explain why relabeling does not cover one named representation.
[PROVED] A006 gives the raw fresh-label bound; A007 rejects density-only transfer.
[PROVED] A009 formalizes CAT as a verified call-local affine quotient for monitored native code.
[PROVED] A010/A011 work directly in established RO-AGM/AGMOS and are now the main candidate contribution.
[PROVED] One solver call must have oracle/sampling coefficient rank at least \(q-n\) with nonnegligible probability.
[PROVED] A011 makes full-rank coefficient-oblivious uniform-sample calls rare; solver feedback is the remaining obstruction.
[EMPIRICAL] All 70 shared tests and 23 P2.2 tests pass; the 27-page PDF integrates A010/A011 and passed full-page visual QA.

## A010 theorem

[PROVED] Let a single-stage fixed game give a call-algebraic reduction at most
\(n\) non-base source elements. Group-valued RO or AGMOS answers may be
adaptive, correlated, or redundant. At a \(q\)-SDH solver call, normalize the
explanations of \(H,X_1,\ldots,X_q\) to
\[
  (g,B_1,\ldots,B_{n_\tau},Q_1,\ldots,Q_{s_\tau}).
\]

[PROVED] Earlier solver replies add no permanent coordinate. If a deterministic
perfect-solver reply is \(Y=H^a\), with \(a=(x+c)^{-1}\), the simulator knows
\(a\) and substitutes \(a\) times the explanation row of \(H\). Copies and
rewinds restore these rows with the transcript; malformed calls return no
group element.

[PROVED] Split the normalized \((q+1)\)-row matrix as
\(C_\tau=[C_{\tau,I}\mid C_{\tau,Q}]\), and set
\(\sigma_\tau=\operatorname{rank}C_{\tau,Q}\). Then
\[
  \operatorname{rank}C_\tau\le n_\tau+1+\sigma_\tau.
\]
If \(\sigma_\tau<q-n\), the matrix has a nonzero left kernel.

[PROVED] The left-kernel vector is a nonzero polynomial of degree at most \(q\)
whose roots include the hidden exponent of every valid query. Concrete checks
\(X_j=H^{a^j}\) reject malformed calls and select the unique candidate.
Arbitrary nonidentity bases and \(x=0\) are covered.

[PROVED] Therefore a fully-black-box RO-AGM/AGMOS reduction basing \(q\)-SDH on
a hard fixed game must with nonnegligible probability reach one call with
\[
  \sigma_\tau\ge q-n.
\]
If \(\delta\) is that event probability and \(\mu\) bounds expected-PPT attacks
on the fixed game, then
\(\delta\ge1/p-\nu-\epsilon_{\mathrm{ext}}-\mu\). Under strict-PPT hardness,
subtract the negligible root-compiler distance as well.

## Sharpness and scope

[PROVED] Split \(I_{q+1}\) into \(n+1\) initial columns and \(q-n\) oracle
columns. It has full row rank, oracle rank \(q-n\), and zero left kernel. Thus
no coefficient-only argument can improve the threshold.

[PROVED] The identity witness is not a positive reduction and need not arise
from useful admissible samples. The theorem does not rule out genuine rank
\(q-n\), non-algebraic source outputs, target-to-source maps outside the typed
interface, or non-black-box use of solver code.

[PROVED] A011 bounds validity by
\(\min\{1,r(r-1)/r^\sigma\}\) for coefficient-independent uniform samples,
below \(1/r\) at full rank when \(q\ge n+3\), but not after solver feedback.

[PROVED] Pairing outputs in \(G_T\) do not add source coordinates. The older
bilinear statement remains only a typed degree-two trace lemma with at most
\(\binom{\kappa+2}{2}+\tau\) target coordinates; it is not a universal
target-valued separation.

## Novelty boundary

[CITED] Lu--Zhandry own the root-list mechanism. Fuchsbauer--Kiltz--Loss supply
AGM and group-valued-RO explanations. Lipmaa--Parisella--Siim supply AGMOS
explanations over prior oblivious samples. Faonio--Fiore--Russo show a positive
AGMOS-style \(q\)-SDH application.

[EMPIRICAL] A bounded primary-source search did not locate the call-local
\(q-n\) rank lower bound or the combined rank-or-rarity statement. The
candidate new part is that established-model extension, adaptive answer
normalization, and first-call incidence law. This is not a priority proof.

## Validation

[EMPIRICAL: CPython 3.13.4, Windows 11, 2026-07-26] All 70 shared tests and all
23 P2.2 tests pass; bytecode compilation passes.

[EMPIRICAL] Seven A010 tests cover previous-answer substitution, the exact
identity boundary, its deficient neighbor, malformed queries, invalid layouts,
and exhaustive perfect-solver agreement over
\(r\in\{2,3,5,7\}\), \(q\in\{1,2,3\}\).

[EMPIRICAL] The rank-budget test enumerates 36,928 binary matrices at \(q\le2\)
with \(q+1\) redundant sampling columns and checks every case below the rank
floor. Three A011 tests exhaust 20,195 affine images over \(\mathbb F_2\) and
\(\mathbb F_3\). These validate the implementation, not the general proofs.

## Next branch

[PROVED] The next nonredundant question is a solver-feedback-stable incidence
invariant or same-source bounded-degree oracle-relation theorem. Existing TOFR
does not mechanically cover the needed relations. Alternatively, construct a
useful high-rank reduction. Do not return to density-only or count arguments.

## Invariants

- Do not claim the root-list mechanism, ordinary AGM case, or negative search as new.
- Charge coefficient rank, not the number or entropy of oracle answers.
- Substitute every prior deterministic solver reply before measuring rank.
- Keep expected-PPT exactness separate from strict-PPT statistical distance.
- Do not infer a positive reduction from the identity-matrix sharpness witness.

## Files that matter

attempts/A010-oblivious-rank-barrier.md, attempts/A011-rank-or-rarity.md,
audits/AUDIT-A010-2026-07-26.md, code/oblivious_rank.py, both rank test files,
refs/faonio-fiore-russo-2024.md, NOTES.md, and OPEN_QUESTIONS.md.
