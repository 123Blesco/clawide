# Sub-goals -- P2.2

- [PROVED] **SG-01 (complete):** Fixed typed notation for $q$-SDH, DHI/DDHI,
  BDHI/DBDHI, weak BDHI variants, DHE/DDHE, gap-BDHE, and $q$-aBDH; near-name
  variants are not identified without tuple equality.
- [PROVED] **SG-02 (complete):** Drew a hardness-implication graph and recorded the
  breaker transformation, oracle-call count, success/advantage preservation,
  and overhead for every edge.
- [PROVED] **SG-03 (complete):** Catalogued DDH, XDH/SXDH, DLIN, co-CDH, and DBDH and
  separated source-group, cross-source, and target-group consequences.
- [PROVED] **SG-04 (complete):** A001 proves that a direct straight-line algebraic SXDH
  embedding fails already at the $x^2$ ladder element.
- [CITED] **SG-05 (complete):** A002 instantiates the Lu--Zhandry GR-BB meta-reduction
  for $q$-SDH, with thresholds $n<q-1$ in one group and
  $\binom{n+2}{2}<q$ in a bilinear group. [Lu--Zhandry 2024]
- [PROVED] **SG-06 (complete):** Isolated the fixed-dimensional prime-order exponent
  span as the common obstruction and recorded the unrestricted
  representation-dependent/non-black-box gap as Q003.
- [PROVED] **SG-07 (complete):** A003 formalizes UR-FBB and proves that it
  implies GR-BB; therefore the published $q$-SDH separation rules it out at the
  same thresholds.
- [PROVED] **SG-08 (complete):** A004 attempts random relabeling for one fixed
  representation and fails at the representation quantifier; native encoding
  operations also destroy the fixed-span trace invariant.
- [PROVED] **SG-09 (complete):** A005 proves that a finitely seeded,
  efficiently computable sparse encoding cannot replace the information-
  theoretic random injection for the full possibly inefficient adversary
  class; doing so requires a computational or query-bounded restriction.
- [PROVED] **SG-10 (complete):** A005 separates the finite-seed distinguisher
  obstruction from the independent fact that breaking an artificial encoding
  does not refute hardness asserted only for a named group family.
- [PROVED] **SG-11 (complete):** A006 extends the trace meta-reduction to a
  named concrete representation when the reduction introduces at most $s$
  unexplained source labels: typed $q$-SDH has threshold $n_1+s_1<q-1$ even
  with pairings, while broader target-valued bilinear $q$-type games safely use
  $\binom{n+s+2}{2}+t<q$.
- [PROVED] **SG-12 (complete):** A007 proves that structured-GGM density
  $\delta$ does not automatically bound A006 freshness: the former controls a
  random-hybrid probability while the latter counts adaptively selected native
  labels.  A transfer needs an additional label budget or rank invariant.
- [PROVED] **SG-13 (complete, superseded):** A008 defines the prefix affine
  trace dimension $d(\tau)=m-\operatorname{rank}(A_\tau)$ and proves the
  affine parametrization, but its theorem statement left the relation-exposure
  interface implicit. A009 supplies the corrected formal theorem.
- [PROVED] **SG-14 (complete):** Derived the affine derivation-DAG and
  conditional successful-factorization corollaries: arbitrarily many
  certified derived labels over $k$ native seeds add at most $k$ dimensions,
  while density alone remains insufficient. The typed bilinear trace has at
  most $\binom{\kappa+2}{2}+\tau$ coordinates; this is not by itself a
  target-valued separation theorem.
- [EMPIRICAL] **SG-15 (complete):** Exact $\mathbb F_{101}$ fixtures and
  thirteen unit tests validate prefix-rank bookkeeping, the nonzero
  moment-curve annihilator, hidden-root inclusion, malformed-query rejection,
  arbitrary bases, repeated calls, alternative certificates, the $x=0$ edge
  case, and exhaustive CAT/perfect-solver agreement over small prime fields.
- [PROVED] **SG-16 (complete):** A009 formalizes CAT-FBB as a pair $(R,T)$:
  $R$ may use one named concrete representation, while the PPT monitor $T$
  supplies a total equality-checked query map and group-verifiable affine
  certificate before every solver call, with explicit state, copy, and rewind
  semantics. The qualitative guarantee includes possibly inefficient solvers;
  a separate quantitative subtype records the success loss.
- [PROVED] **SG-17 (complete):** The specialized $q$-SDH simulator computes
  $0\ne\lambda\in\ker(\widetilde M^\mathsf T)$ for the rows of
  $H,X_1,\ldots,X_q$, enumerates the roots of
  $f_\lambda(Z)=\sum_{j=0}^q\lambda_jZ^j$, and uses real-group checks to
  select the unique valid exponent. Lu--Zhandry Section 1.1 already gives this
  base-inclusive count and threshold $\kappa<q$. The simulation is exact in
  Las Vegas expected polynomial time; a verified cutoff compiler gives strict
  PPT at negligible statistical distance across the polynomial call bound.
- [PROVED] **SG-18 (complete):** Separated the candidate contribution from
  prior work: Lu--Zhandry already use the specialized column-space mechanism,
  root list, and group checks. AGM, RO-AGM, and AGMOS are the closest model
  comparisons. CAT-FBB's only potentially separate scope is the verified
  call-local affine quotient for native fixed-representation labels; no strict
  extension or priority claim is established, and arbitrary no-monitor code
  remains open.
- [PROVED] **SG-19 (complete):** Restricted the structured-GGM bridge to
  call-relevant labels with exposed star derivations or successful
  factor-base factorizations, and restated the bilinear result as a typed
  degree-two trace lemma rather than a general separation.
- [PROVED] **SG-20 (complete):** A010 normalizes every RO-AGM/AGMOS solver-call
  explanation to the generator, fixed-game inputs, and prior group-valued
  oracle answers. Earlier deterministic perfect-solver replies are substituted
  by known scalar multiples of their queried-base rows, including under
  repeated calls, copies, and rewinds.
- [PROVED] **SG-21 (complete):** If a fixed game supplies at most $n$
  non-base source elements, a fully-black-box RO-AGM/AGMOS reduction basing
  $q$-SDH on that game must with nonnegligible probability reach one call
  whose oracle coefficient block has rank $\sigma\ge q-n$. The threshold is
  exact for coefficient-only arguments. Seven new tests bring the P2.2 total
  to twenty and cover the sharp boundary, redundant oracle columns, prior-
  answer substitution, malformed calls, and exhaustive small-field semantics.
- [PROVED] **SG-22 (complete):** A011 proves the exact coefficient-oblivious
  rank-or-rarity bound
  $\Pr[u+DQ\in\mathcal M_q]\le\min\{1,r(r-1)/r^\sigma\}$. Combined with
  A010, a full-rank first call has validity at most
  $(r-1)/r^{q-n-1}$, below $1/r$ for $q\ge n+3$. Three new tests bring the
  P2.2 total to twenty-three and exhaust all 20,195 three-row/two-sample
  affine images over $\mathbb F_2$ and $\mathbb F_3$.
- [PROVED] **SG-23 (complete):** Reframed the paper around the established-model
  oracle-rank lower bound and rank-or-rarity theorem, retained CAT-FBB as a
  complementary monitored-representation result, compiled a 27-page PDF,
  rendered every page, and completed visual, text-extraction, citation, and
  placeholder checks.
