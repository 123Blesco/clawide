# P1.5 - A unified theory of transfers

## Setting

Let $E/\mathbb F_q$ be an elliptic curve and let $P\in E(\mathbb F_q)$ have
prime order $r$.

## Task

Classify the curves for which there is a polynomial-time computable injective
homomorphism from $\langle P\rangle$ to a group with a subexponential discrete
logarithm algorithm.

- [CITED] Trace-one elliptic curves over prime fields admit the anomalous-curve
  reduction of Semaev (1998), Satoh--Araki (1998), and Smart (1999).
- [CITED] Prime-order subgroups with small embedding degree admit pairing
  reductions to finite-field multiplicative groups (Menezes--Okamoto--Vanstone
  1993; Frey--Ruck 1994).

The research question is whether a structurally different third transfer
exists, or whether a classification can rule one out in a stated class.

## Deliverables

1. A precise definition, including an explicit decision about Weil descent.
2. End-to-end validated additive and multiplicative transfer demonstrations.
3. A common structural description of the two known cases.
4. A candidate-target table with a reason for every inclusion or exclusion.
5. A restricted classification statement, with its proof or precise gaps.

## Scope

All computations use toy parameters under the repository-wide 60-bit ceiling.

## Q004 control results and novelty-grade resolution

- [PROVED] A025 satisfies the former literal class-group existence checklist.
  On an
  infinite trace-zero $j=1728$ family, the degree-two pairing character maps
  through the conductor exact sequence into the ordinary ring class group
  $\operatorname{Pic}(\mathbb Z+p\mathbb Z[i])$.
- [PROVED] A projective pairing value $1+ti$ maps to the reduced class of
  $(1+t^2,2pt,p^2)$, and Gaussian ideal extension converts the target DLP
  back to the same finite-field torus.
- [PROVED] This is a valid class-group transfer but not a structurally new
  mechanism: it is the known bilinear transfer in an ordinary ring-class
  presentation.
- [CITED] A026's proposed effective conductor-kernel inverse is not new:
  Hühnlein--Takagi (1999) reduce the class-number-one case to finite-field
  DLP, and Castagnos--Laguillaumie (2009) give the effective kernel
  isomorphism for general conductor.
- [PROVED] A027 nevertheless proves a source-side theorem for every
  evaluator, including direct form synthesis. In the source CM field, a
  target whose conductor is supported on \(\{p,r\}\) either exposes an
  explicit \(\mathbb F_r\) linearizer or forces trace \(2\) and embedding
  degree one.
- [PROVED] A028 closes both residuals at once for every explicit
  imaginary-quadratic order target. The conductor exact sequence gives an
  exhaustive dichotomy for the order-\(r\) image:

  1. a kernel image is exposed by the classical effective conductor inverse
     in a tame finite-field torus or a wild additive \(\mathbb F_r\)-line;
  2. a nonzero maximal projection has a canonical virtual unit
     \(\mathfrak a^r=(\alpha)\), and a suitable split
     \(q\equiv1\pmod r\) gives the injective character
     \[
     [\mathfrak a]\longmapsto
     \alpha^{(q-1)/r}\bmod\mathfrak q\in\mu_r(\mathbb F_q).
     \]
- [PROVED] Compact relative-generator tracking evaluates the maximal
  character in polynomial time without expanding the
  \(\Theta(r\log|D_K|)\)-bit generator.
- [CONDITIONAL: the standing ERH/GRH convention] Effective Chebotarev finds a
  separating \(q\) in expected polynomial time with
  \(\log q=O(\log r+\log(\log|D_K|+2))\).
- [PROVED] Hence the ordinary quadratic class presentation never supplies an
  independent third endpoint: every nonzero evaluator, including arbitrary
  direct form synthesis, post-composes to a finite/local residue character.
  This does not assert that the source evaluator cannot exist or that its
  resulting finite-field character is pairing-derived.
- [PROVED] SG-30 is unchanged and separate. A028 starts from a supplied
  explicit target and does not construct a succinct prescribed-order
  maximal class group from arbitrary \(r\).
- [PROVED] A029 subsequently closes the target-only SG-30 problem
  unconditionally. For every odd prime \(r\),
  \[
  \mathcal O_r=\mathbb Z+r^2\mathbb Z[i],\qquad
  \Delta_r=-4r^4,
  \]
  and the canonical reduced form
  \[
  [r^2,2r,r^2+1]
  \]
  has exact class order \(r\). Its discriminant has
  \(2+4\log_2r=\Theta(\log r)\) bits and lies inside the SG-25 window.
  This target theorem remains separate from the source evaluator and is the
  wild additive conductor branch predicted by A028.
- [PROVED] A030 sharpens that separation to a complexity equivalence. The
  class number \(r(r-\chi_{-4}(r))/2\) contains exactly one factor of \(r\),
  so A029's wild line is the unique Sylow \(r\)-subgroup. A polynomial-time
  nonzero evaluator into the A029 target exists if and only if source ECDLP
  is polynomial-time solvable.
- [PROVED] A031 gives a new evaluator-independent endpoint theorem. If an
  arbitrary source homomorphism lands in an affine algebraic group over
  \(\mathbb F_{p^e}\) with a faithful \(m\)-dimensional representation and
  \(em=(\log r)^{O(1)}\), then an order-\(r\) image matrix either:

  1. has \(r=p\), exposes the scalar through its nilpotent part, and Hasse
     forces the anomalous trace-one case; or
  2. has an eigenvalue of exact order \(r\) in degree at most \(em\), forcing
     \(\operatorname{ord}_r(p)\le em\) and the MOV/Frey--Rück regime.

  This requires no rational-map hypothesis and permits disconnected and
  noncommutative targets.
- [PROVED] Combining A028 and A031 yields the A032 trichotomy for every
  ordinary quadratic class evaluator: it either solves source ECDLP in
  polynomial time through an additive character, forces the known pairing
  regime through a same-characteristic multiplicative character, or produces
  a cross-characteristic converter
  \[
  \langle P\rangle\longrightarrow
  \mu_r(\mathbb F_{\ell^d}),\qquad \ell\ne p.
  \]
- [PROVED] A033 closes the standard lift-and-specialize route to that last
  converter. Prime-to-\(p\) torsion lifts uniquely through a same-prime
  nilpotent thickening, but after adjoining an order-\(r\) second fiber the
  homomorphic sections are indexed by
  \(\operatorname{Hom}(C,T)\simeq\mathbb F_r\); choosing a nonzero section is
  exactly choosing the missing converter. A canonical/Deuring CM torsion
  bridge or a torsion bridge on a rational lifted curve requires an explicit
  number field of degree \(\Omega(r)=2^{\Omega(\log r)}\), by the checked CM
  and rational torsion-degree theorems.
- [PROVED] A034 closes the most direct residue-level reuse of finite-field
  labels. If \(H\subset\mathbb F_p^\times\) has prime order \(r\), the least
  positive representatives of its elements cannot retain a nonzero labelled
  multiplication table modulo any distinct prime \(\ell\): their positive
  sum would be divisible by \(p\ell\) while being strictly below
  \(rp<p\ell\). A target-field multiplicative character is also incompatible
  with the Ward EDS recurrence. Thus neither a perfectly periodic EDS label
  nor a genuine same-characteristic character can be turned into the missing
  converter by canonical scalar reduction.
- [PROVED] The coefficientwise extension-field version is also sharply
  constrained. Reinterpreting the same canonical
  \(\mathbb F_{p^e}\)-coefficient vectors in characteristic \(\ell\) can be
  nonzero only when
  \(\ell<r\) and \(\operatorname{ord}_r(\ell)\le e\). This follows by applying
  the same sum argument to one positive coordinate.
- [PROVED] A035 closes the entire base-change-natural finite/local algebraic
  route. Over \(\mathbb Z[1/r]\), the nonzero character functor
  \(\underline C_r\to\mu_r\) is the primitive-root torsor
  \[
  \operatorname{Spec}\mathbb Z[1/r,T]/(\Phi_r(T)).
  \]
  It is finite etale of degree \(r-1\), has no integral section, and every
  finite locally free parameter algebra that trivializes it has rank at
  least \(r-1=2^{\Omega(\log r)}\). Local roots in characteristics \(p\) and
  \(\ell\) merely define the exponent-preserving relation
  \(\zeta_p^x\mapsto\zeta_\ell^x\); they do not evaluate it from source
  coordinates.
- [PROVED] A036 closes every basis-free or insufficiently oriented bit-level
  implementation, without assuming that the evaluator is algebraic or
  rational. If \(D\) is its public target-orientation data in
  \(\mathbb F_{\ell^d}\), then a nonzero \(D\)-canonical character requires
  \[
    \operatorname{ord}_r(\ell)
      \mid|\operatorname{Gal}(\mathbb F_{\ell^d}/\mathbb F_\ell)\cdot D|.
  \]
  In particular, no \(\mathbb F_\ell\)-rational presentation can work when
  \(\ell<r\). Frobenius-symmetric multiplicative postprocessing also
  collapses: the norm of the \(r\)-torsion to \(\mathbb F_\ell\) is one
  whenever \(\operatorname{ord}_r(\ell)>1\).
- [PROVED] A037 shows that Frobenius trace does not compress this orientation
  into a second succinct global bridge. If
  \(f=\operatorname{ord}_r(\ell)\), the corresponding prime Gaussian period
  has characteristic-zero degree
  \[
    m=\frac{r-1}{f},\qquad fm=r-1.
  \]
  Hence a polynomial-degree local root field and a polynomial-degree global
  period field cannot coexist.
- [PROVED] A038 closes a fully oriented translation-filter mechanism. For
  any spectrally full scalar source feature \(u\), a target-field-linear
  combination of translates \(u(Q+kP)\) equal to a nonzero character must
  use all \(r\) shifts. Even with coefficients in the full oriented target
  field, one nonzero base-field target coordinate needs
  at least
  \[
    \left\lceil
      \frac{r-\operatorname{ord}_r(\ell)}
           {\operatorname{ord}_r(\ell)}
    \right\rceil+1
  \]
  shifts. This is exponential for every polynomial-degree SG-39 target.
- [PROVED] A039 strengthens A038 to a source feature with \(z\) Fourier
  zeros. If the target has Fourier support \(h\) and the filter uses \(t\)
  translated probes, then \(t(z+h)\ge r\). A polynomial-tap character filter
  therefore requires exponentially many spectral zeros.
- [PROVED] A039 also isolates those zeros arithmetically for every
  nonconstant integer-lifted feature. They occur at nonzero frequencies in
  characteristic \(\ell\ne r\) only when \(\ell\) divides the explicit
  nonzero resultant
  \(\operatorname{Res}(\Phi_r,\sum_jw_jX^j)\); the zero-frequency exception
  is \(\ell\mid\sum_jw_j\).
- [PROVED] A040 permits several fixed integer-valued feature channels with
  arbitrary linear cancellation. In characteristic zero, fewer than
  \(r-1\) rational probe vectors cannot span a primitive character. For a
  fixed finite dictionary and tap budget \(t\le r-2\), modular failure can
  occur only at prime divisors of one explicit nonzero product
  \(\Delta_{\mathcal V,t}\) of cyclotomic obstruction resultants.
- [PROVED] A041 permits arbitrary polynomial combinations of fixed integer
  features. If the total-degree-\(D\) evaluation space contains a primitive
  character, its rational Hilbert rank is the full \(r\), so
  \[
    \binom{m+D}{m}\ge r
  \]
  and an explicitly expanded polynomial needs at least \(r-1\) monomials.
  Whenever that evaluation space has smaller rational rank, modular
  containment forces \(\ell\) to divide one explicit nonzero sum-zero
  annihilator resultant. The unrestricted polynomial algebra contains a
  character exactly when the joint feature tuple is injective.
- [PROVED] A042 permits arbitrary branch partitions with polynomial leaves.
  Galois saturation and Chebotarev's prime Fourier-minor theorem force every
  characteristic-zero leaf evaluation code to be full on its branch, hence
  \[
    B\binom{m+D}{m}\ge r.
  \]
  For integral features and \(M=\binom{m+D}{m}<r\), the product of the
  nonzero annihilator resultants over all \((M+1)\)-point subsets gives one
  explicit \(\Delta_{U,D}\). Outside its prime divisors, the same linear-\(B\)
  bound holds uniformly over every branch partition and arbitrary
  extension-field leaf coefficients.
- [PROVED] A043 removes any restriction on how the rational source features
  before a circuit cut are computed. If their interface has dimension \(w\),
  a target-oriented Schur suffix of multiplication degree \(D\) has dimension
  at most \(\binom{w+D-1}{w-1}\). For one final quotient \(p/q=c_a\), let
  \(e\) be the projective Galois-orbit size of the denominator evaluation
  shape. Every leaf code then has dimension at least
  \[
    \min\left\{|S|,1+\frac{r-1}{e}\right\}.
  \]
  Hence orientation-free denominators (\(e=1\)) do not help, while a uniform
  \(B\)-leaf model satisfies
  \(M\max\{B,e\}\ge r-1\). Fixed integral denominators also have a
  partition-uniform weighted subset-resultant obstruction.
- [PROVED] A044 answers A043's immediate rank--rank question negatively and
  sharply in the pure-root subclass. Writing
  \(j=tk(j)+a(j)\), the maximally oriented denominator
  \(q_j=\zeta_r^{-a(j)}\) and numerator \(p_j=\zeta_r^{tk(j)}\) satisfy
  \(p_j/q_j=\zeta_r^j\) inside a common rational code of exact dimension
  \[
    t+\left\lceil\frac rt\right\rceil-1.
  \]
  Taking \(t=\lceil\sqrt r\rceil\) gives \(O(\sqrt r)\), so no linear
  simultaneous-orbit-rank theorem can close target-mixed division. Conversely
  every pure cyclotomic-monomial pair on \(s\) points has common-envelope
  dimension \(M\) satisfying
  \(s\le\lfloor(M+1)^2/4\rfloor\). This is a sharp algebraic escape, not an
  evaluator: computing its mixed-radix labels from \(jP\) still requires the
  missing scalar information.
- [PROVED] A045 iterates this escape and proves an exact logarithmic
  compression theorem. If \(j=\sum_i2^ia_i(j)\), then
  \[
    f_i(j)=\zeta_r^{2^ia_i(j)},\qquad
    \prod_i f_i(j)=\zeta_r^j.
  \]
  Every \(f_i\) has rational Galois rank two and maximal projective orbit,
  while all factors lie in one rational code of exact dimension
  \(1+\lceil\log_2r\rceil\). More generally a mixed-radix family has exact
  common dimension \(1+\sum_i(d_i-1)\). This proves that final algebraic rank
  and factor depth alone cannot close SG-39.
- [PROVED] A045 also closes this explicit compression as a source
  construction: evaluating its exposed factors from \(jP\) is
  polynomial-time equivalent to ECDLP, since each factor is either \(1\) or
  the public value \(\zeta_r^{2^i}\) and therefore reveals one scalar bit.
  This is representation-independent for the named factor registers, but it
  is not a lower bound for an arbitrary circuit that never exposes them.
- [PROVED] A046 removes the digit-specific hypothesis. Suppose arbitrary
  coordinate-aware subroutines expose
  \(g_i(jP)\in\{\zeta^u:u\in U_i\}\) for public exponent alphabets and
  \[
    \prod_i g_i(jP)^{\varepsilon_i}=\zeta^{aj+b}.
  \]
  Public table lookup recovers every selected exponent and hence
  \(j=a^{-1}(\sum_i\varepsilon_i u_i-b)\) in
  \(O(\sum_i|U_i|)\) target operations. Thus every exposed
  polynomial-total-size public cyclotomic factorization is ECDLP-complete,
  with no rationality, degree, branch, denominator, source-coordinate, or
  characteristic assumption on the factor evaluators.
- [PROVED] A047 also removes the public alphabet and exponent-label
  hypotheses. If each exposed factor image \(V_i\) has polynomial total size
  and lies in one unknown coset \(\gamma_i\mu_r\), encode a factor tuple by
  its signed symbol-incidence row \(z(j)\). The product identity supplies an
  unknown linear functional
  \[
    z(j)\cdot\theta=j.
  \]
  For \(m\) random known multiples \(T_sP\), a distribution-free
  rank-increment lemma gives
  \[
    \Pr\!\left[z(J)\notin
      \operatorname{span}\{z(T_1),\ldots,z(T_m)\}\right]
    \le\frac{A+1}{m+1}.
  \]
  Whenever the challenge row is in the span, applying the same linear
  combination to the known \(T_s\) recovers \(J\), without target DLP,
  alphabet enumeration, exponent labels, or coset representatives. Random
  self-reduction therefore makes every polynomial-\(A\) evaluator of this
  type a randomized polynomial-time source ECDLP solver.
- [PROVED] A049 removes *all* factor-coset and cyclic-target hypotheses. Let
  \(T\) be any finite abelian target with public polynomial-bit annihilator
  \(N\), and encode every distinct exposed factor value by a signed one-hot
  row over \(R=\mathbb Z/N\mathbb Z\). A module-span relation among
  calibration and challenge rows maps formally to the same relation among
  \(h^{aT_s+b}\) and \(h^{aJ+b}\), hence recovers \(J\bmod r\). For total
  alphabet \(A\),
  \[
    \Pr[\text{decoding failure}]
    \le
    \frac{(A+1)\lceil\log_2N\rceil}{m+1}.
  \]
  Thus every exposed polynomial-total-alphabet signed factorization into a
  polynomial-bit finite abelian target is ECDLP-complete, even when one
  factor meets many \(\mu_r\)-cosets or \(r^2\mid N\). A048's public
  direct-summand projection is a strict intermediate case; A049 needs no
  projection.
- [OPEN] The last converter is the genuine remaining endpoint problem.
  Generic and rational models are excluded by A007--A013 and standard
  algebraic lifts by A033; A034 also excludes EDS-preserving and scalar
  canonical-residue rebasing; A035 excludes all natural common-base
  finite/local character bridges and dense cyclotomic parameters; A036
  additionally proves that full Frobenius orientation is necessary; A037
  rules out hiding it through a Gaussian-period trace bridge; A038--A039
  exclude all single-feature linear translation filters except the
  explicitly isolated large-defect resultant-prime cases; A040 also closes
  every fixed finite multi-feature linear dictionary outside its explicit
  exceptional primes; A041 closes every fixed bounded-degree or sparse
  polynomial feature algebra outside its own explicit exceptional primes;
  A042 closes all piecewise polynomial partitions there as well, with a
  linear rather than quadratic branch tradeoff; A043 additionally closes
  arbitrary rational/Boolean preprocessing followed by a bounded Schur
  suffix and every projectively orientation-free final denominator; A044
  proves that a fully target-mixed pure-root denominator has a square-root
  algebraic escape; A045 iterates it to logarithmic dimension; A046--A047
  decode labelled and unknown-single-coset alphabets; and A049 closes every
  exposed polynomial-total-alphabet signed factorization into any
  polynomial-bit finite abelian target.
  No unconditional gate-count lower bound covers every fully oriented
  exceptional-prime, adaptive, superpolynomial-alphabet, final-only
  target-mixed or nonseparable nested-division, or
  extension-coordinate Boolean/bit-mixing program, and no such converter is
  constructed here. P1.5 is therefore reopened at SG-39 rather than being
  called unrestrictedly complete.
