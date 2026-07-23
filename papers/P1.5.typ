#import "lib/paper.typ": *

#show: paper.with(
  title: "Unified Transfers: Class Targets and Cross-Prime Barriers",
  subtitle: "From arbitrary same-characteristic evaluators to the Frobenius-orientation boundary",
  pid: "P1.5",
  keywords: ("ECDLP", "transfer maps", "anomalous curves", "MOV/Frey–Rück", "Weil descent", "class groups", "Kummer pairing", "generic group model", "algebraic groups"),
  abstract: [
    The two textbook attacks that break special elliptic curves — the anomalous
    additive reduction of Semaev, Satoh–Araki and Smart, and the
    MOV/Frey–Rück pairing reduction — are both instances of one operation:
    evaluate a nonzero character of a prime-order cyclic source group into a
    group whose discrete logarithm is easy. We formalise this as a *transfer
    package*, an injective homomorphism $phi_I : ⟨ P ⟩ -> G_I$ with polynomial
    setup and evaluation cost and a subexponential target DLP, settle the status
    of Weil descent inside it (it counts, as a known third geometric family),
    and ask the problem's question: does a *structurally different* fourth
    transfer exist, or can one be ruled out in a stated class? We give a
    restricted classification and give an explicit pairing-derived
    ordinary-class control construction. We prove
    (i) an algebraic-group rigidity theorem: every global homomorphism
    $E -> H$ into an affine group is trivial and every nontrivial one has
    elliptic image isogenous to $E$; (ii) a generic-source impossibility
    theorem: any transfer using only a random source-group oracle would, via
    Shoup's $O(m^2 \/ r)$ bound, solve the generic DLP in $r^(o(1))$ queries;
    (iii) rational-evaluator lower bounds — an affine subgroup homomorphism of
    common pole degree $D$ forces $D >= r \/ 2$, a $B$-branch piecewise map
    forces $max(1,D) B^2 >= r \/ 4$, and the decision-tree depth obeys
    $d + 2 b >= log_2 r - O(log log r)$; and (iv) a base classification sending
    finite/local and function-field class targets back to trivial or Jacobian
    ones. An evaluator-sandwich argument makes point-to-class evaluation
    polynomial-time equivalent to the source DLP given a target oracle, so
    class-number size arguments alone cannot close the problem. We first give
    a pairing-derived ordinary ring-class control. We then prove the stronger
    target theorem. Every exact order-$r$ element of an explicit
    imaginary-quadratic Picard group is exposed either by the effective
    conductor residue quotient or by a maximal Kummer character. In the
    latter branch, $frak(a)^r=(alpha)$ defines a canonical virtual unit and a
    suitable split $q equiv 1 mod r$ gives
    $[frak(a)] |-> alpha^((q-1)/r) mod frak(q) in mu_r(FF_q)$.
    Compact relative-generator tracking makes evaluation polynomial without
    expanding $alpha$; under the standing ERH/GRH convention, effective
    Chebotarev finds a short separator in expected polynomial time. Hence
    every ordinary quadratic class evaluator, including arbitrary direct-form
    synthesis, post-composes to a finite/local residue character. The class
    presentation is not an independent fourth mechanism. This is a
    factorization theorem, not a proof that the source evaluator cannot exist
    or that its residue character is pairing-derived. Finally, the separate
    prescribed-order target problem has an unconditional deterministic
    solution: for every odd prime $r$, the reduced form
    $[r^2,2r,r^2+1]$ has exact order $r$ in the order of discriminant
    $-4r^4$. Its encoding has $Theta(log r)$ bits and its subgroup logarithm
    is the exposed wild conductor coordinate. This makes evaluation into that
    target polynomial-time equivalent to source ECDLP. Finally, without any
    rational-map hypothesis, an arbitrary evaluator into a same-characteristic
    affine target with faithful matrix dimension $m$ forces either the
    anomalous case or embedding degree at most $m$ times the target field
    degree. Combining this matrix theorem with the class factorization leaves
    one honest ordinary-class residual: cross-characteristic representation
    conversion. We then close its standard algebraic lift-and-specialize
    route: same-prime torsion lifting is unique, useful second-prime sections
    are exactly the missing converters, and dense canonical/Deuring or
    rational global torsion bridges require degree exponential in the source
    bit length. Finally, a subgroup-sum theorem excludes rebasing a
    prime-field character by reducing its least positive representatives
    modulo a distinct prime, while a Ward-recurrence calculation excludes an
    EDS from itself being a multiplicative character. Finally, every
    base-change-natural finite/local character bridge is classified by the
    primitive-root torsor over $ZZ[1/r]$. It has no integral section, and
    every dense finite locally free parameter algebra trivializing it has
    rank at least $r-1$. Two small local fibers only recover the
    exponent-preserving relation whose evaluation is SG-39. We finally remove
    all circuit-internal assumptions from the surviving symmetry argument:
    if $D$ is the public target-orientation data, any $D$-canonical nonzero
    character requires
    $op("ord")_r(ell)$ to divide the Frobenius-orbit size of $D$.
    Basis-free and symmetric Boolean/bit evaluators are therefore impossible,
    and norm postprocessing collapses on the $r$-torsion. The theorem is sharp
    when a full target orientation is supplied. Frobenius-trace compression
    does not evade it: the local root degree $f=op("ord")_r(ell)$ and the
    corresponding global Gauss-period degree $(r-1)/f$ have exact product
    $r-1$. Keeping the orientation does not rescue a single translated
    feature: if its cyclic Fourier spectrum is full, a target-field filter
    needs all $r$ shifts, and one nonzero base-field output coordinate needs
    at least $ceil((r-f)/f)+1$ shifts. More generally, $t$ taps from a
    feature with $z$ Fourier zeros to a target of support $h$ satisfy
    $t(z+h)>=r$. A nonconstant integer-lifted feature has nonzero-frequency
    holes only in characteristics dividing one explicit nonzero cyclotomic
    resultant. Fixed multi-feature cancellation, bounded-degree polynomial
    postprocessing, and arbitrary polynomial branch partitions are then
    closed generically by Galois rank and subset resultants. An
    arbitrary-preprocessing Schur cut reaches one final quotient whenever
    the denominator orientation is controlled. The fully target-mixed
    pure-root case has a sharp square-root algebraic escape, but its
    mixed-radix construction explicitly reads the unknown scalar and is not
    an evaluator. Iterating the split gives a sharper result: the primitive
    character is a product of $ceil(log_2 r)$ rank-two binary factors in an
    exact common rational code of dimension $1+ceil(log_2 r)$. Evaluating
    those exposed factors is polynomial-time equivalent to ECDLP because
    they reveal the scalar bits. More generally, any exposed factor tuple in
    public cyclotomic exponent alphabets of polynomial total size is
    ECDLP-complete by exponent-table lookup, regardless of its coordinate
    implementation. Even the alphabets, exponent labels, coset assumptions,
    and cyclic target are unnecessary. For a finite abelian target with
    public annihilator $N$, known source multiples calibrate formal
    factor-incidence rows over $ZZ/N ZZ$. With total alphabet $A$ and $m$
    calibrations, decoding failure is at most
    $(A+1)ceil(log_2 N)/(m+1)$. Polynomial $A$ and $log N$ therefore yield
    randomized polynomial-time ECDLP.
  ],
)

= Introduction

Most of elliptic-curve cryptography rests on a single empirical fact: for a
well-chosen curve $E \/ FF_q$ and a point $P$ of large prime order $r$, the best
known algorithm for the discrete logarithm problem (ECDLP) in $⟨ P ⟩$ is a
generic square-root method costing $Theta(sqrt(r))$ group operations. The
qualifier *well-chosen* is doing real work. A handful of curve families are
catastrophically weaker, and in each case the break has the same shape: one
constructs an efficiently computable, injective group homomorphism from
$⟨ P ⟩$ into some other group where the discrete logarithm is
subexponential or polynomial, evaluates it on the challenge, and finishes in the
easy target. Two such *transfers* are classical. Anomalous curves over prime
fields, where $hash E(FF_p) = p$, admit the additive reduction of Semaev
@semaev1998, Satoh–Araki @satoharaki and Smart @smart1999, which maps
$⟨ P ⟩$ to $(FF_p, +)$ in linear time. Curves with small embedding degree
$k$ admit the MOV @mov and Frey–Rück @freyruck pairing reduction, which maps
$⟨ P ⟩$ into $mu_r subset FF_(q^k)^times$ and finishes with index calculus in
the finite field.

The problem posed as P1.5 asks whether these are the only mechanisms, or merely
the only *known* ones. Concretely: *classify the curves for which there is a
polynomial-time computable injective homomorphism from $⟨ P ⟩$ to a group with
a subexponential discrete logarithm algorithm.* This is a question about the
existence of transfers, and it is genuinely open in full generality. What we can
do — and what this paper does — is give a precise operational definition,
identify the common structure of the two known cases, prove that entire natural
classes of would-be transfers cannot exist, and identify the exact ordinary
class-group object that had remained. We first construct a pairing-derived
control by composing the known degree-two pairing with a conductor exact
sequence. We then prove that every prime-order subgroup of every explicit
imaginary-quadratic Picard target has a removable finite/local residue
character. We finally solve the separate uniform prescribed-order target
problem by an explicit wild ring-class family and use it to prove an exact
evaluator/ECDLP equivalence. A final matrix theorem classifies arbitrary
evaluators into polynomial-dimensional same-characteristic affine targets.
The deliverable is a
*restricted classification*, an evaluator-independent quadratic class-target
factorization, a succinct exact-order target constructor, and a sharper
cross-characteristic frontier quantified by Frobenius-orientation, spectral,
multi-feature Galois-span, polynomial evaluation-code, and piecewise
character-interpolation theorems.

#keybox(title: "Main finding")[
  The anomalous and pairing transfers are two instances of one construction: a
  nonzero character of a prime-order source into an easy target, made injective
  automatically by the prime-order kernel argument. Weil descent is a known
  third *geometric* family under any honest definition. We prove that no
  structurally new transfer can be *generic* in the source (it would break
  Shoup's bound), *rational of low degree* into an affine target
  ($D >= r \/ 2$, and $max(1,D) B^2 >= r \/ 4$ with branching), or *rational
  into a proper or mixed target* (its image is forced to be elliptic and
  isogenous to $E$). The ordinary-class residual nevertheless has a positive
  realization: on a succinct trace-zero $j=1728$ family, pair into
  $mu_r subset FF_(p^2)^times$ and apply the conductor quotient to
  $op("Pic")(ZZ+p ZZ[i])$. The resulting fixed-discriminant reduced-form map is
  injective and has a subexponential target DLP, but it factors through and back
  to the known pairing target. More generally, the conductor/maximal dichotomy
  exposes every order-$r$ quadratic Picard image in a local conductor factor or
  a split-prime Kummer power residue. Algebraic separation is unconditional;
  uniform short-prime setup uses the same ERH/GRH convention as the rigorous
  class-group target route. Separately, no hypothesis or auxiliary prime is
  needed to construct an exact-order target: in
  $op("Pic")(ZZ+r^2 ZZ[i])$, the reduced form
  $[r^2,2r,r^2+1]$ has exact order $r$ and discriminant $-4r^4$. This closes
  the target-only SG-30 problem but supplies no source evaluator. Indeed, any
  evaluator into its unique order-$r$ line is polynomial-time equivalent to
  source ECDLP. More broadly, the order-$r$ image matrix of any arbitrary
  evaluator into a polynomial-dimensional same-characteristic affine target
  forces anomalous trace one or polynomial embedding degree. Thus the only
  ordinary-class endpoint not collapsed to a polynomial solver or MOV is an
  explicit cross-characteristic representation converter. Canonical lifting
  does not construct it. Prime-to-characteristic torsion lifts uniquely
  through a same-prime nilpotent thickening; after an order-$r$ second fiber
  is attached, the homomorphic sections are exactly the graphs of the
  possible converters. Standard dense global torsion lifts have degree
  $Omega(r)$. A prime-field character also cannot be moved to another prime
  by reducing its least positive representatives: their sum gives a short
  simultaneous multiple of both characteristics. Nor can a target
  multiplicative character retain the Ward EDS recurrence. The remaining
  natural finite/local route is the primitive-root torsor: it has no
  $ZZ[1/r]$-section, and any dense finite parameter algebra has rank at least
  $r-1$. Small local splitting degrees do not evaluate the transport between
  the two encodings. More sharply, if $D$ is all public target-orientation
  data, an arbitrary $D$-canonical evaluator requires
  $op("ord")_r(ell)$ to divide the Frobenius-orbit size of $D$. Thus
  basis-free and symmetric bit-mixing constructions are impossible.
  Replacing the orientation by its Frobenius trace only exchanges local
  degree $f$ for global Gauss-period degree $(r-1)/f$. Even with the full
  orientation public, Fourier deconvolution forces all $r$ translated probes
  for a spectrally full single source feature; a single base-field coordinate
  costs at least $ceil((r-f)/f)+1$. If the source has $z$ spectral zeros and
  the target support has size $h$, then $t$ taps obey $t(z+h)>=r$; for a
  nonconstant integer-lifted feature, holes occur only at prime divisors of
  its cyclotomic resultant. More generally, fewer than $r-1$ rational probes
  cannot span a primitive character. Any smaller fixed integral
  multi-feature span can do so after reduction only at prime divisors of an
  explicit nonzero resultant. For nonlinear polynomial postprocessing, one
  primitive character forces the degree-bounded unital evaluation code to
  have full dimension $r$; a lower-rank degree works only at another explicit
  resultant prime. Polynomial branching trades only linearly against
  monomial capacity:
  $B binom(m+D,m)>=r$, uniformly over every partition outside one explicit
  subset-resultant prime set. The remaining case must exploit an exceptional
  or adaptively selected target prime, hide exponential expansion in a
  succinct factored circuit, or use divisions and Boolean/bit/carry mixing.
]

== Contributions and honest scope

We contribute (i) the transfer-package definition and its boundary examples,
with an explicit decision about Weil descent (§3); (ii) a common character
framework for the two elementary transfers, anchored in Belding's dual-number
pairing @belding2007 (§3.2); (iii) a candidate-target taxonomy with a reason for
every verdict (§4, #ref(<fig:tax>)); (iv) the algebraic-group rigidity theorem
(§5); (v) the generic-source impossibility theorem (§6); (vi) rational-evaluator
degree, branch and depth lower bounds, adversarially audited (§7); (vii) the
CM/ray class-group obstructions with explicit class-number bounds (§8); (viii)
  the evaluator sandwich and discriminant-window analysis (§9); (ix) an explicit
  pairing-to-ring-class transfer, with fixed-discriminant form encoding and a
  target-DLP conversion (§9.4); (x) the conductor/maximal Kummer factorization
  for every explicit imaginary-quadratic target (§11); (xi) an unconditional
  uniform exact-order ring-class target of discriminant $-4r^4$ and its exact
  evaluator/ECDLP equivalence (§11.1); (xii) the arbitrary-evaluator affine
  endpoint collapse and ordinary-class trichotomy (§11.2); (xiii) the
  cross-characteristic lift barrier for canonical/Hensel/CRT/dense-global
  torsion bridges (§11.3); (xiv) the cyclotomic character-torsor
  classification of base-change-natural finite/local bridges (§11.5);
  (xv) the arbitrary-algorithm Frobenius-orientation barrier and norm
  collapse (§11.6); (xvi) the exact Gauss-period local/global degree product
  (§11.7); (xvii) the fully oriented translation-filter spectral lower bounds
  (§11.8); (xviii) the spectral-defect product and lifted-feature resultant
  criterion (§11.9); (xix) the rational Galois-span and fixed-dictionary
  exceptional-prime barriers for arbitrary linear multi-feature cancellation
  (§11.10); (xx) the full-Hilbert-rank, nonlinear exceptional-resultant, and
  joint-injectivity theorems for polynomial feature algebras (§11.11);
  (xxi) the full restricted-rank, linear-branch, and partition-uniform
  resultant theorems for piecewise polynomial characters (§11.12);
  (xxii) the arbitrary-preprocessing Galois--Schur cut,
  projective-denominator orbit bound, and weighted fixed-denominator
  resultant theorem (§11.13); and (xxiii) end-to-end toy
  validation of the known transfers, the ring-class realization, the maximal
  Kummer character, the exact-order constructor, and the negative probes (§10,
  #ref(<fig:scaling>), #ref(<fig:buell>), #ref(<fig:window>)).

A further contribution is the exact mixed-radix target-denominator escape
and matching monomial-envelope lower bound in Section 11.14, followed by the
exact multidigit envelope and binary source-completeness theorem in
Section 11.15 and the coordinate-independent public-exponent decoder in
Section 11.16. Section 11.17 removes the public alphabets, exponent labels,
and coset representatives by calibrating a hidden factor-incidence
functional on known source multiples. Section 11.18 replaces the field span
by a finite-module span and thereby removes every coset, cyclicity,
direct-summand, and repeated-$r$ restriction from exposed
polynomial-alphabet factors.

The final cross-characteristic audit additionally contributes the
canonical-residue subgroup-sum barrier, Ward-recurrence incompatibility, and
the dense cyclotomic-parameter rank barrier. Its final symmetry theorem
applies to arbitrary presentation-covariant Boolean programs, but is sharp
and does not cover a fully oriented circuit. The Gauss-period theorem also
closes trace compression of the required orientation. The translation-filter
theorem then gives an exponential lower bound with that orientation public,
but only for one full-spectrum source feature with linear translated
postprocessing. The defect theorem extends this to every single feature with
subexponential spectral defect and isolates exceptional target
characteristics for integer-lifted features. The Galois-span theorem permits
arbitrary linear cancellation among several fixed channels and excludes every
sub-$r-1$ probe span outside its explicit finite resultant-prime set. The
polynomial feature-algebra theorem extends this to every fixed bounded degree
or explicit sparse expansion, but deliberately makes no gate-count claim for
a succinct factored circuit. The piecewise theorem adds arbitrary polynomial
branch partitions and improves the branch tradeoff from quadratic to linear
inside this forward-character model. The Galois--Schur cut then allows
arbitrary rational or Boolean preprocessing before a bounded-width
target-oriented suffix, and proves that a projectively orientation-free final
denominator gives no escape. The mixed-radix theorem then shows that a fully
oriented pure-root denominator can evade every linear rank--rank bound in
common rational dimension $O(sqrt(r))$, while a bipartite incidence argument
proves that this square-root scale is sharp in the monomial subclass. The
construction itself reads digits of the unknown source scalar. Iterating the
split to binary digits compresses the common rational code all the way to
dimension $1+ceil(log_2 r)$, but every exposed rank-two factor reveals one
source-scalar bit and is therefore ECDLP-complete to evaluate. The
public-exponent theorem extends this to every exposed polynomial-total-size
cyclotomic factor alphabet without inspecting its coordinate implementation.
The calibration-span theorem further removes the public alphabet, its
exponent labels, and its coset representative whenever each finite factor
image lies in one unknown cyclotomic coset. The finite-module theorem then
closes every exposed polynomial-total-alphabet signed factorization into any
polynomial-bit finite abelian target.

We state the scope plainly. This is *not* a solution of the unrestricted
classification over arbitrary target categories. The rational negative
classification is complete only within
the models it names — global algebraic-group homomorphisms, generic source
oracles, rational decision-tree evaluators into affine/proper/mixed targets,
and the standard class-target bases. Outside those models, arbitrary
high-degree or non-rational evaluators remain unclassified in general. For
explicit imaginary-quadratic ordinary-class targets, however, the later
factorization is independent of the evaluator model. The later matrix theorem
also closes every polynomial-dimensional same-characteristic affine endpoint.
What remains is a cross-characteristic extension-coordinate problem, not a
hidden class-group, canonical-lift, EDS, scalar-reduction, or natural
cyclotomic-character mechanism. A036 further shows that it cannot be
basis-free or Frobenius-symmetric, and A037 shows that a polynomial-degree
Gaussian-period bridge cannot compress the orientation. A038 closes every
spectrally full single-feature translated linear filter even with that
orientation public. A039 closes every such filter with subexponential
spectral defect and makes lifted-feature holes an explicit resultant-prime
exception. A040 closes fixed finite multi-channel linear cancellation outside
another explicit finite exceptional-prime set. A041 closes fixed
bounded-degree and explicitly sparse polynomial combinations outside its own
finite exceptional set. A042 closes arbitrary polynomial branch partitions
there as well. A043 additionally closes arbitrary rational preprocessing
followed by a bounded-depth Schur suffix and one final denominator of bounded
projective cyclotomic orbit. A044 proves that target-mixed pure-root
denominators have a sharp square-root algebraic escape, but not a
coordinate-computable evaluator. A045 iterates that escape to logarithmic
common dimension, and A046 proves every exposed public-small-cyclotomic
factor tuple ECDLP-complete. A047 removes the public alphabets, labels, and
coset representatives for finite factor images contained in individual
cyclotomic cosets. A049 removes the coset and cyclic-target assumptions
entirely by finite-module calibration. Adaptive exceptional-prime
interfaces, superpolynomial-alphabet factorizations, final-only circuits,
general nonseparable additive/algebraic intermediates, and unrestricted
Boolean/carry combinations remain unclassified.
The
target interface publicly
supplies its maximal
discriminant, conductor, and conductor factorization.

= Setting and notation

Fix a finite field $FF_q$ of characteristic $p$ and an elliptic curve
$E \/ FF_q$ with identity $O$. Let $P in E(FF_q)$ have prime order $r$ and write
$C = ⟨ P ⟩$ for the cyclic source group. An instance is a tuple
$I = (q, E, P, r)$ drawn from an infinite family; we set
$n = ceil(log_2 r)$ and let $L$ denote the full encoded input length, requiring
$L = n^(O(1))$ so that "polynomial time" always means polynomial in $n$. For an
imaginary-quadratic order of discriminant $Delta$ we write $h(Delta)$ for its
class number and $B = log_2 abs(Delta)$ for its discriminant bit length. We use
$mod$ for reduction, $⟨ dot ⟩$ for the subgroup generated, and reserve $phi$
for a transfer evaluator. The single standing fact we lean on repeatedly:

#lemma(name: [prime-order kernel])[
  #tag("PROVED") Any nonzero group homomorphism out of a group of prime order is
  injective, because its kernel is a proper subgroup of a group of prime order
  and hence trivial.
]

This is why every transfer question reduces to *nonzero character* plus *easy
target*: injectivity is free once the character is nonzero and the source has
prime order.

= The unified transfer framework

We first make "transfer" precise, so that inclusion and exclusion are decidable
rather than rhetorical.

== The transfer package

#definition(name: "transfer package")[
  For an infinite family of instances $I = (q, E, P, r)$ with $n = ceil(log_2 r)$
  and encoded input length $L = n^(O(1))$, a *transfer package* consists of a
  uniformly and effectively presented finite group $G_I$, setup data of size
  polynomial in $L$, and a uniform evaluator
  $
    phi_I : ⟨ P ⟩ --> G_I
  $
  such that: (1) the encoding length and group-operation cost in $G_I$ are
  polynomial in $L$; (2) $phi_I (Q)$ is computable from the ordinary
  representation of $Q in ⟨ P ⟩$ in expected polynomial time in $L$; (3) $phi_I$
  is a group homomorphism, injective on $⟨ P ⟩$; and (4) given $phi_I (P)$ and
  $phi_I (Q)$, a uniform target algorithm recovers the logarithm in expected
  time $exp(o(n))$, including all precomputation attributable to the instance.
  The evaluator need not compute $phi_I^(-1)$; randomised evaluators and target
  algorithms are allowed with the same expected-cost bounds.
]

The four requirements are exactly what separates a genuine attack from a
tautology. Requirement (1)–(2) rule out the two most tempting cheats.

#remark(name: "boundary examples")[
  #tag("PROVED") A lookup table of all $r$ source points fails: its setup and
  representation cost are exponential in $n$. The abstract isomorphism
  $[m] P |-> m mod r$ is *not* a transfer unless its evaluator is supplied
  independently, because evaluating it *is* the source DLP. A constant map, the
  $x$-coordinate map, and a hash-to-group map fail injectivity, the homomorphism
  requirement, and the homomorphism requirement respectively. An efficiently
  computable isogeny to another generic elliptic curve does not qualify merely
  from being injective: requirement (4) still needs a subexponential target
  algorithm, which a generic curve does not supply.
]

== One character framework for the two elementary transfers

Both classical transfers instantiate the same three-step pattern: build an
auxiliary structure, evaluate a fixed functional that is a nonzero homomorphism
on $C$, and land in an easy target. #ref(<tab:frame>) makes the parallel
literal. Belding's construction @belding2007 of a nondegenerate Weil-pairing
analogue on $p$-torsion over the dual numbers is what turns the loose analogy
"both linearise the group" into an actual common mechanism: the anomalous
reduction is a pairing attack too, into an additive rather than multiplicative
target.

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: (left, left, left, left, left),
    table.hline(stroke: 0.7pt),
    table.header(
      [*Case*], [*Auxiliary structure*], [*Fixed functional*], [*Easy target*], [*Nondegeneracy*],
    ),
    table.hline(stroke: 0.5pt),
    [Char. $p$ ($r = p$)],
      [$p$-adic / dual-number thickening],
      [connecting / formal-log map on $p$-torsion],
      [$(FF_q, +)$ or additive quotient],
      [image of $P$ nonzero],
    [Prime-to-$p$],
      [Weil or Tate pairing on $E[r]$],
      [$T |-> e_r (T, Q)$, fixed independent $Q$],
      [$mu_r subset FF_(q^k)^times$],
      [$e_r (P, Q) eq.not 1$],
    table.hline(stroke: 0.7pt),
  ),
  caption: [The two elementary transfers as one construction (SG-04). Each fixed
  functional is a nonzero homomorphism on $C$, hence injective by the
  prime-order kernel lemma; the auxiliary structures differ but the
  nondegeneracy certificate is the same. Belding @belding2007 supplies the
  missing $p$-torsion pairing that makes the top row literally a pairing attack.],
) <tab:frame>

#tag("CITED") Semaev @semaev1998 handles all rational characteristic-$p$
torsion, not only the prime-field equation $hash E(FF_p) = p$; the additive
family is genuinely broader than the anomalous prompt suggests.
#tag("CONJECTURE") A genuinely new *elementary* transfer would need a computable
nonzero character not induced by a local connecting map, a bilinear torsion
pairing, or a geometric descent; any explicit family meeting the transfer
definition and provably outside all three refutes the negative assessment.

== The Weil-descent decision

Weil descent is not excluded by terminology; it is admitted when it meets the
definition. #tag("CITED") Gaudry–Hess–Smart @ghs construct explicit
homomorphisms from selected characteristic-two elliptic-curve groups into
Jacobians over a smaller field. #tag("PROVED") If a constructed homomorphism has
kernel order coprime to $r$, its restriction to $C$ is injective, since the
kernel meets the order-$r$ subgroup trivially; concretely, for a degree-$d$
separable cover $pi : C' -> E$ the composite $pi_* pi^* = [d]$, so pullback is
injective on $r$-torsion whenever $r divides.not d$. #tag("CONDITIONAL", detail: "EGT-2009 family/smoothness hypotheses") A descent into the low-degree
high-genus Jacobian families of Enge–Gaudry–Thomé @egt2009 has a subexponential
$L(1 \/ 3)$ target algorithm. #tag("PROVED") But merely rewriting
$E(FF_(q^n))$ as the rational points of a Weil restriction supplies *no* target
algorithm and fails requirement (4). Thus Weil descent is a known *third
geometric target family* under the definition — prior art, not a newly
discovered mechanism.

= Taxonomy of candidate targets

The problem asks for a candidate-target table with a reason for every verdict.
#ref(<fig:tax>) records ours; §5–§11 supply the proofs. The organising principle
is that a target must be able to *contain* an order-$r$ element and to *receive*
it homomorphically from the source, and that requirement (4) demands the target
DLP be genuinely easier than the source.

#fig("/figures/P1.5/taxonomy.svg", width: 82%, caption: [
  Candidate-target verdicts (SG-05/SG-06/SG-22/SG-33/SG-36). E = excluded by
  proof, K = known established mechanism, C = conditional or neutral, and R =
  residue-factorized by A028.
  Every additive/affine target is excluded away from $r = p$ by exponent or
  algebraic-group rigidity; every natural CM/ray class construction is excluded
  by orientation loss, size, or transparency; covers and descent are the known
  geometric family. Every explicit ordinary imaginary-quadratic target has a
  finite/local post-character, whether its source evaluator is pairing-derived
  or not.
]) <fig:tax>

#tag("PROVED") *Local formal groups and additive char-$p$ rings.* If $r$ is a
unit in the coefficient ring, the formal multiplication series
$[r](T) = r T + O(T^2)$ is invertible, so there is no nonzero formal
$r$-torsion; the underlying additive group of a characteristic-$p$ ring is
killed by $p$ and has no order-$r$ element for $r eq.not p$. The case $r = p$ is
the additive/local family of #ref(<tab:frame>), not a new target.
#tag("CITED") *Drinfeld modules* have underlying group $GG_a$ @poonen2021, so
their finite additive points have exponent $p$; excluded for $r eq.not p$.
#tag("PROVED") *Tori* are affine, so every global algebraic map $E -> T$ is
trivial (§5); the only maps that survive live on $E[r]$ and are the established
pairing route. *Jacobians of covers and Weil restrictions* are the geometric
branch (§3.3). The subtle rows — the endomorphism-order class group, ray class
groups, and a separately constructed number-field class group — are treated in
§8–§9.

= Algebraic-group rigidity

The first structural theorem explains why every *global* attempt to map $E$ into
an affine target dies, and why every nontrivial global map stays on the elliptic
side.

#theorem(name: "algebraic-group classification")[
  #tag("PROVED") Let $k$ be a finite field, $E \/ k$ an elliptic curve, $H \/ k$
  a smooth finite-type algebraic group, and $f : E -> H$ an algebraic-group
  homomorphism. The reduced image of $f$ is either trivial or an elliptic
  abelian subvariety of $H$; in the latter case $f : E -> f(E)$ is an isogeny.
  In particular, if $H$ is affine then $f$ is trivial.
]

#proof[
  $E$ is proper and connected, so $f(E)$ is a proper connected closed subgroup
  of $H$. #tag("CITED") A complete connected group variety is an abelian
  variety, and a complete algebraic group is anti-affine @milne2022. The image
  has dimension at most one: if zero, connectedness makes it the identity; if
  one, it is an elliptic curve. In the nonconstant case the kernel is
  zero-dimensional and finite, so $E$ surjects isogenously onto its elliptic
  image. If $H$ is affine, the image is both proper connected and affine, so
  every coordinate function pulls back to a global regular function on the
  complete curve $E$, hence to a constant, and $f$ is trivial.
]

#remark(name: "why this does not close the problem")[
  #tag("PROVED") The theorem classifies *global morphisms* $E -> H$, but a
  transfer evaluator need only be defined on the finite set $C = ⟨ P ⟩$ and need
  not extend to a morphism on $E$. MOV evades it because fixing the second
  pairing argument gives a character only on $E[r]$, not a global map
  $E -> GG_m$. The anomalous transfer evades it because it uses a lift or
  infinitesimal thickening and a connecting map, not a global map
  $E \/ FF_p -> GG_a$. The theorem is a rigidity backdrop; the real content is
  how far a *subgroup-only* evaluator can escape it.
]

= Generic-source impossibility

If a would-be transfer touches the source only through the abstract group
operations — no coordinates, no lift, no pairing — then it cannot exist. This is
the black-box floor.

#theorem(name: "generic-source impossibility")[
  #tag("PROVED") Fix a uniformly random injective encoding
  $sigma : ZZ \/ r ZZ -> S$ and give the algorithm handles $sigma(1), sigma(x)$
  with only the generic addition, inversion, identity and equality oracles on
  the source. No infinite family of transfer packages whose setup and evaluation
  make $r^(o(1))$ expected source-oracle calls can have both an injective
  homomorphic evaluator and an $exp(o(log r))$ target DLP algorithm.
]

#proof[
  Give the alleged package the generic DLP challenge $(sigma(1), sigma(x))$. Run
  its counted setup and compute $h = phi(sigma(1))$ and $y = phi(sigma(x))$.
  Because $phi$ is a homomorphism, $y = x h$; because the source has prime order
  and $phi$ is injective, $h$ has order $r$, so the promised target algorithm on
  $(h, y)$ returns $x$. Let $q(r) = r^(o(1))$ bound the composition's expected
  source-oracle calls and truncate after $4 q(r) \/ delta$ calls; by Markov's
  inequality the truncated generic DLP algorithm still succeeds with probability
  at least $3 delta \/ 4$, with deterministic query cap $m = r^(o(1))$.
  #tag("CITED") Shoup's random-encoding bound @shoup gives success
  $O(m^2 \/ r) = r^(-1 + o(1))$, which tends to zero — a contradiction. Target
  representation, group operations and precomputation are harmless: after
  composition they are arbitrary local computation by the generic source
  algorithm.
]

The theorem draws the exact boundary. #tag("CITED") The anomalous transfer
crosses it through coordinates and a $p$-adic or dual-number lift; MOV/Frey–Rück
crosses it through line functions, an auxiliary torsion point and extension-field
arithmetic; Weil descent crosses it through equations, Frobenius, a field basis
and divisor maps. #tag("PROVED") Hence *every* qualifying transfer must exploit a
representation-specific source operation — generic ideal, class, ray or level
arithmetic on the target side cannot by itself evade the bound. A surviving
point-to-class candidate must expose the concrete source operation that extracts
scalar-sensitive information; this is a complete black-box classification, not an
unrestricted one.

= Rational-evaluator lower bounds

The next escape is a coordinate formula: a rational map on $E$, homomorphic only
on $C$, computed from ordinary point coordinates. We measure such a map by its
geometric degree and prove it must be either exponentially high-degree,
exponentially branched, or linear-depth. Throughout, fix a faithful closed
immersion $rho : H arrow.hook op("GL")_s$ of the affine target and define the *common
pole degree* $D = delta_rho (F)$ of a rational $F : E arrow.squiggly H$ as the
degree of the least effective divisor $cal(P)(F)$ on $E_(overline(k))$ for which
every matrix entry of $rho F$ lies in $L(cal(P)(F))$. The base change to
$overline(k)$ is essential: all zero counts happen on the geometric curve.

#theorem(name: "affine rational rigidity")[
  #tag("PROVED") Let $H \/ k$ be affine and $F : E arrow.squiggly H$ be defined
  at every point of $C$ with $F|_C$ a homomorphism, and put $D = delta_rho (F)$.
  If $r > 2 D$ then $F$ is the constant identity. Hence every nontrivial, and so
  every injective, rational affine transfer satisfies $D >= r \/ 2$.
]

#proof[
  Put $M = rho(F(P))$. For each entry,
  $g_(i j)(X) = f_(i j)(X + P) - sum_ell f_(i ell)(X) M_(ell j)$ has pole degree
  at most $2 D$ (a translate of $cal(P)(F)$ plus $cal(P)(F)$) and vanishes at all
  $r$ points of $C$ by the subgroup law. Since $r > 2 D$, a nonzero function
  cannot have more zeros than its pole degree, so $g_(i j) equiv 0$ and
  $rho(F(X + P)) = rho(F(X)) M$ identically. Right multiplication by the
  invertible constant $M$ preserves, at each geometric point, the largest pole
  order among the entries, so $cal(P)(F)$ is invariant under translation by $P$.
  Every translation orbit has $r$ points while $deg cal(P)(F) = D < r$, forcing
  $cal(P)(F) = 0$. All entries of $rho F$ are then global regular functions on
  the proper connected curve $E$, hence constants; $F(0) = 1$ makes the constant
  the identity.
]

Branching does not rescue the construction, and the improvement over the
naive bound is real: the adversarial-partition argument gives a quadratic, not
cubic, branch penalty.

#theorem(name: "piecewise overlap obstruction")[
  #tag("PROVED") Let $phi : C -> H(k)$ be an injective homomorphism agreeing on
  each of $B$ nonempty branch sets with a rational map of common pole degree at
  most $D$, and put $m = ceil(r \/ B)$ and $D_+ = max(1, D)$. Then
  $
    m (m - 1) <= 2 D (r - 1), quad "hence" quad D_+ B^2 >= r \/ 4 .
  $
]

#proof[
  Take a largest branch $S$, $abs(S) = eta >= m$, with rational map $F$. For
  $t in C$ set $R(t) = abs({x in S : x + t in S})$; counting ordered pairs of
  $S$ by difference gives $sum_(t eq.not 0) R(t) = eta(eta - 1)$. If some
  $R(t) > 2 D$, then at more than $2 D$ points both $x, x + t in S$, so
  $F(x + t) = phi(t) F(X)$; the entrywise defect
  $rho(F(X + t)) - rho(phi(t)) rho(F(X))$ has pole degree at most $2 D$ and more
  than $2 D$ zeros, hence vanishes identically. As $t eq.not 0$ has order $r$,
  translation invariance forces $cal(P)(F) = 0$, $F$ constant, and
  $rho(phi(t)) = I$, contradicting injectivity. Thus every
  $R(t) <= 2 D$, so $eta(eta - 1) <= 2 D (r - 1)$; monotonicity in $eta >= m$
  and a short case split on $r$ versus $2 B$ give $D_+ B^2 >= r \/ 4$.
]

#corollary(name: [decision-tree depth])[
  #tag("PROVED") In the rational decision-tree model — base functions of pole
  degree $<= D_0$, binary $+, -, times, \/$ gates, at most $b$ binary decisions
  per path ($B <= 2^b$ transcripts), arithmetic depth $<= d$, and $M$ output
  entries — pole growth gives $D <= M 2^d D_0$, so an injective affine transfer
  obeys $d + 2 b >= log_2 r - log_2 (4 M D_0)$. For $M D_0 = (log r)^(O(1))$ this
  reads $d + 2 b >= n - O(log n)$; with no branching, $d >= log_2 r - log_2(2 M D_0)$.
]

#tag("CITED") These are depth lower bounds in a restricted algebraic model, not
superpolynomial-time bounds: depth $Theta(n)$ with polynomial size is compatible
with them, and Miller's pairing program is exactly that case — a linear-length
straight-line program representing a function of expanded degree $Theta(r)$
@miller2024. #tag("CITED") The bound also refuses to exclude MOV: a Miller
function has divisor of size $Theta(r)$, so its pole degree already exceeds the
$r \/ 2$ threshold, and its polynomial-time evaluation lives entirely in the
short-program exit. Proper and mixed targets are equally rigid.

#theorem(name: "proper and mixed targets")[
  #tag("PROVED") (i) A rational $F : E arrow.squiggly H$ into a smooth proper
  algebraic group with $F(0) = 1_H$ extends to a global homomorphism
  $E -> H^0$, with trivial or elliptic-isogenous image. (ii) Fewer than $r$
  rational branches into such an $H$ collapse to one global homomorphism on $C$,
  even for disconnected or noncommutative $H$. (iii) For a single rational map
  into a smooth algebraic group with Chevalley sequence
  $1 -> L -> H^0 -> A -> 1$, the proper projection is global; if the affine
  cocycle $c(X, Y) = F(X + Y)(F(X) F(Y))^(-1)$ has fibrewise pole degree $D < r$
  in each controlled fibre, then $F$ is global with trivial or
  elliptic-isogenous image.
]

#proof[
  #tag("CITED") A rational map from the normal curve $E$ to a proper variety
  extends uniquely to a morphism @stacks; its image lies in the identity
  component $H^0$, an abelian variety over the perfect field $k$
  @milne2022, and a zero-preserving morphism of abelian varieties is a
  homomorphism by rigidity @milneav; §5 then classifies the image. For (ii),
  some branch has distinct $X, Y$; setting $t = F(0)$ and
  $alpha(Z) = t^(-1) F(Z)$ gives a pointed morphism, and
  $beta = "Int"(t) compose alpha$ is a global homomorphism agreeing with $phi$ on
  the generator $X - Y$, hence on all of $C$. For (iii), the projection
  $pi F$ is global by (i), so $c$ is $L$-valued and vanishes on $C^2$; each
  entry of $rho(c) - I$ has the $r$ points of $C$ as zeros and pole degree
  $D < r$ in each fibre, so it vanishes, $F$ is a rational homomorphism, and the
  translation trick removes its poles with Galois descent to $k$ @conrad2002.
]

The adversarial audit behind these statements — constant maps, translations,
disconnected and noncommutative targets, non-faithful representations,
exceptional characteristic, and adversarial partitions — is recorded in full in
the repository's rational-transfer review; the closest prior art is
interpolation and zero-estimate theory on commutative algebraic groups
@fischlernakamaye2014, which does not state the prime-subgroup defect bound, the
$B^2$ tradeoff, or the proper-branch collapse.

= The CM and ray class-group obstructions

The most natural place to look for a fourth transfer is a class group, where an
order-$r$ element is plausible and the Hafner–McCurley relation method
@hafnermccurley gives a subexponential target DLP. Every *natural* class
construction nonetheless fails, for three distinct reasons.

== Orientation loss

#lemma(name: "orientation loss")[
  #tag("PROVED") If $P$ has prime order $r$, then for every $1 <= m < r$ one has
  $⟨ m P ⟩ = ⟨ P ⟩$ and, for any endomorphism subring $R$,
  $"Ann"_R (m P) = "Ann"_R (P)$, because multiplication by $m$ is an
  automorphism of the order-$r$ subgroup. Hence any label determined only by the
  annihilator, the cyclic kernel, or the kernel-isogeny quotient is constant on
  the nonzero source points and cannot be an injective homomorphism for odd $r$.
]

#tag("EMPIRICAL", detail: "8 ordinary j=1728 curves, 13<=p<=421, 368 points")
Complete enumeration on ordinary $j = 1728$ curves found exactly one CM
eigenvalue, annihilator label, cyclic kernel and canonical Vélu quotient per
subgroup, matching the lemma
(`probe_cm_class_targets_full_20260722.csv`). #tag("CITED") The standard CM
construction runs the *other* way — an ideal $frak(a)$ defines a kernel
$E[frak(a)]$ and an oriented quotient @chvw2022 — so it is not a
point-to-ideal character.

== The endomorphism class group is too small

Even ignoring orientation, the curve's own endomorphism class group cannot hold
a large-prime image, by an explicit analytic bound.

#proposition(name: [class-number bound])[
  #tag("PROVED") Every imaginary-quadratic order of discriminant $Delta$
  satisfies $h(Delta) <= (3 \/ pi) sqrt(abs(Delta)) (log abs(Delta) + 2)^2$.
  Consequently the endomorphism order of an ordinary $E \/ FF_q$, whose
  discriminant divides the Frobenius discriminant $t^2 - 4 q$, has
  $h(op("End") E) <= (6 \/ pi) sqrt(q)(log(4 q) + 2)^2$, which is below $q \/ 2$
  for every $q >= 2^21$. Thus it cannot contain an order-$r$ image when
  $r >= q \/ 2$.
]

#proof[
  #tag("CITED") The ring class-number formula @cox2013 writes $h(f^2 d_K)$ as
  $h(d_K) f$ times local factors over a unit index, and the imaginary-quadratic
  analytic formula @milnecft gives $h(d_K) = w_K sqrt(abs(d_K)) L(1, chi_(d_K)) \/ (2 pi)$.
  #tag("PROVED") Splitting the $L$-series into blocks of length $abs(d_K)$ and
  using $sum_(a) chi(a) = 0$ per block gives $abs(L(1, chi)) <= log abs(d_K) + 2$;
  with $w_K <= 6$ and $product_(ell divides f)(1 + 1 \/ ell) <= log f + 1$ the
  order bound follows. Substituting $abs(Delta_(op("End") E)) <= 4 q$ and
  checking the ratio to $q \/ 2$ decreases past $q = 2^21$ gives the threshold.
]

#tag("PROVED") This does not exclude a *separately constructed* order of much
larger discriminant, nor the regime $r << q$ — which is precisely why the
residual survives.

== Ray classes and their transparency

#tag("PROVED") For $K = QQ(i)$ and odd $r$, Milne's ray-class formula @milnecft
gives $abs(op("Cl")_r (QQ(i))) = (r - 1)^2 \/ 4$ if $r equiv 1 mod 4$ and
$(r^2 - 1) \/ 4$ if $r equiv 3 mod 4$, so $r$ does not divide the modulus-$r$
ray class number. #tag("PROVED") At modulus $r^2$ the $r$-adic valuation is $2$,
and the congruence subgroup linearises:
$
  (1 + r ZZ[i]) \/ (1 + r^2 ZZ[i]) tilde.equiv (ZZ[i] \/ r ZZ[i], +), quad
  1 + r z |-> z ,
$
because $(1 + r x)(1 + r y) equiv 1 + r(x + y) mod r^2$. #tag("PROVED") This
yields an order-$r$ target with an immediate logarithm — but $[m] P |-> 1 + r m$
is only an abstract homomorphism, since evaluating it from $[m] P$ is the source
DLP. The principal units move *lifts* inside one fibre of multiplication-by-$r$,
not the $r$ source points, and full level rescaling reaches the multiples $m P$
through $(ZZ \/ r ZZ)^times$, a multiplicative action of order $r - 1$ that omits
the identity and does not respect the additive source law. #ref(<fig:tax>)'s ray
cell is excluded on these grounds, sharpened in §9.

= The evaluator sandwich and the ordinary-class control

Class-group size alone does not construct an evaluator. The reason is a two-way
reduction that we make explicit; the construction later in this section supplies
the missing evaluator through pairing data rather than through size estimates.

#theorem(name: "evaluator sandwich")[
  #tag("PROVED") Let $phi : C -> G$ be a fixed nonzero homomorphism with all
  public setup supplied, $h = phi(P)$ of order $r$, so $phi(x P) = h^x$. Write
  $T_"src"$, $T_"eval"$, $T_"tgt"$ for source-DLP, evaluation, and target-DLP
  costs. Then
  $
    T_"eval" <= T_"src" + O(log r) T_G, quad
    T_"src" <= T_"eval" + T_"tgt" + (log r)^(O(1)) .
  $
  Hence, given a target-DLP oracle, evaluation and source DLP are polynomial-time
  Turing equivalent; a polynomial evaluator plus an $exp(o(log r))$ target DLP is
  exactly a subexponential source ECDLP reduction.
]

#proof[
  Source DLP recovers $x = log_P Q$ and computes $h^x$ by double-and-add, giving
  the first bound. Evaluation followed by target DLP computes $Y = phi(Q)$ and
  recovers $x = log_h Y$, giving the second. The two together are a Turing
  equivalence.
]

#tag("PROVED") The sandwich is the honest heart of the problem. It shows that
target ideal arithmetic and class-number estimates *alone* can never give an
unconditional negative answer: once a known order-$r$ target element exists, the
only remaining content is the complexity of converting a concrete source point
into the corresponding power of that element. A universal impossibility theorem
  for an arbitrary evaluator must therefore restrict its coordinate/bit/lift
interface or prove a genuinely new lower bound for the concrete source family.

== Base classification and the discriminant window

#tag("PROVED") The possible *bases* of a class target collapse cleanly. Every
finite or local base has trivial Picard group, since every invertible module
over a local ring is free of rank one and a finite ring is a product of local
ones @stacks. A pointed global function-field class group is
$op("Pic")^0(C') tilde.equiv J_(C')(FF_q)$ @milnejv, a Jacobian target already
covered by §7; a modulus produces a generalised Jacobian, a mixed target also
covered. Thus a genuinely distinct class target must be a global number-field
order. #tag("PROVED") Standard dense global lifts are excluded by Parent's
torsion bound @parent1999: a rational order-$r$ point over a degree-$d$ number
field forces $r <= 65(3 d - 1)(2 d)^6$, so $d > (r \/ 12480)^(1\/7)$ and the
lifted encoding is exponential in $n$.

Any qualifying class target must therefore satisfy a two-sided discriminant
constraint, from which the window is immediate.

#proposition(name: [discriminant window])[
  #tag("PROVED") If an imaginary-quadratic order of discriminant bit length
  $B = log_2 abs(Delta)$ contains an order-$r$ class, the class-number bound
  forces $B >= 2 n - O(log n)$ with $n = ceil(log_2 r)$.
  #tag("CONDITIONAL", detail: "ERH + factor-base decomposition") The
  Hafner–McCurley target route @hafnermccurley costs
  $exp(O(sqrt(B log B)))$, which is $exp(o(n))$ exactly when $B log B = o(n^2)$.
  Hence the checked target route requires
  $
    2 n - O(log n) <= B = o(n^2 \/ log n) .
  $
]

#tag("PROVED") The window is nonempty but strict: a target discriminant must
carry roughly twice the source bit length, yet stay below the $n^2 \/ log n$
scale or the subexponential target advantage evaporates. Polynomial bit length
alone is insufficient; the growth exponent must land in the window.

== Why the ray shortcut is not a shortcut

One might hope to substitute the transparent modulus-$r^2$ ray target for the
opaque ordinary class group. It fails for a sharp reason.

#proposition(name: [ray evaluator equivalence])[
  #tag("PROVED") For the linearisation $theta(1 + r z) = z mod r$ and any nonzero
  homomorphism $psi : C -> U_r$ with $U_r = (1 + r ZZ[i]) \/ (1 + r^2 ZZ[i])$,
  pick a nonzero coordinate $u_j$ of $u = theta(psi(P))$; on $Q = x P$ the same
  coordinate of $theta(psi(Q))$ is $x u_j$, so one evaluator call and a field
  inversion return $x$. Thus a ray evaluator and source DLP are polynomial-time
  equivalent.
]

#tag("PROVED") Because the target logarithm is transparent in the ordinary
encoding, any nonzero point evaluator into $U_r$ is *already* a polynomial-time
source-DLP algorithm; the ray target has no intermediate subexponential regime.
This is why the ray target cannot supply the required intermediate
subexponential regime. Before the construction below, the ordinary-class branch
had two logically separate tasks: *construct* a certified order-$r$ class in a
polynomial-bit order inside the window, and *evaluate* a nonzero homomorphism
from finite-field coordinates into it. The sandwich explains why solving only
the first would not have supplied the second.

== Pairing values as ordinary ring classes

#theorem(name: "pairing-to-ring-class transfer")[
  #tag("PROVED") Let $r$ be an odd prime and let $p$ be a prime satisfying
  $p equiv 3 mod 4$ and $r divides p+1$. On
  $E_p : y^2=x^3+x$ over $FF_p$, choose $P$ of order $r$ and the distortion map
  $psi(x,y)=(-x,i y)$ over $FF_(p^2)=FF_p(i)$. If
  $z(Q)=e_r(Q,psi(P))$, then
  $
    phi(Q)=kappa(z(Q)) in op("Pic")(cal(O)_p),
    quad cal(O)_p=ZZ+p ZZ[i],
  $
  is a polynomial-time injective homomorphism. For $z(Q)=a+b i$ with
  $a eq.not 0$, put $t=b a^(-1) mod p$; a canonical output is the reduced
  primitive form equivalent to
  $
    (1+t^2, 2 p t, p^2),
  $
  whose discriminant is always $-4p^2$. The $a=0$ branch is principal and
  makes the evaluator total.
]

#proof[
  #tag("CITED") The conductor exact sequence @conradconductor, specialized to
  $ZZ+p ZZ[i] subset ZZ[i]$, gives
  $
    op("Pic")(cal(O)_p)
    tilde.equiv FF_(p^2)^times/(FF_p^times ⟨ i ⟩),
    quad h(-4p^2)=(p+1)/2,
  $
  and sends a residue $alpha$ to
  $[alpha ZZ[i] inter cal(O)_p]$. #tag("PROVED") The quotient kernel has
  order $2(p-1)$, coprime to the odd prime $r divides p+1$, so it is injective
  on $mu_r$. Directly solving the contraction for $alpha=1+t i$ gives
  $[1+t^2,-p t+p i]$, which is the displayed form under the convention
  $[A,(-B+sqrt(Delta))/2]$. Miller evaluation, one field inversion, and Gauss
  reduction are polynomial in $log p$.
]

#tag("CITED") CRT and Linnik's theorem with Xylouris's exponent $5.2$
@xylouris2011 give, for every odd prime $r$, a prime in the class
$p equiv 3 mod 4$, $p equiv -1 mod r$ with $p <= C(4r)^(5.2)$. Thus the valid
instance family is infinite and $log p=O(log r)$. This is an existence and
input-succinctness statement; the uniform transfer algorithms operate on the
supplied valid tuple $(p,E_p,P,r)$.

#proposition(name: "ring-class target logarithm")[
  #tag("PROVED") Given a primitive reduced form $(A,B,C)$ of discriminant
  $-4p^2$, extend its ideal $J=[A,-B/2+p i]$ to $ZZ[i]$ and compute
  $gamma=gcd_(ZZ[i])(A,-B/2+p i)$. Then
  $
    tau([J])=(gamma mod p)^(2(p-1)) in FF_(p^2)^times
  $
  is independent of representatives. On $kappa(mu_r)$ it is exponentiation by
  $2(p-1) equiv -4 mod r$, hence injective and logarithm-preserving.
]

#proof[
  #tag("PROVED") Primitivity forces $p divides.not A$. Extension to the Euclidean
  domain $ZZ[i]$ is principal, and contraction recovers $J$. Changing the
  Gaussian generator multiplies $gamma$ by a unit, while changing the residue
  representative contributes an $FF_p^times$ factor; exponent $2(p-1)$ kills
  both. Its residue exponent is invertible modulo odd $r$. The Gaussian
  Euclidean algorithm is polynomial in $log p$.
]

#tag("CITED") The remaining finite-field logarithm is exactly the degree-two
target DLP already used by MOV/Frey--Rück; under the same NFS convention its
cost is $L_(p^2)[1/3,O(1)]=exp(o(log r))$ @schirokauer2008. Independently, the
Hafner--McCurley route is conditional on its stated ERH and factor-base
hypotheses. Since $log_2 abs(-4p^2)=Theta(log r)$, the target lies inside the
discriminant window. Thus the construction is a complete control instance.
The efficient map back to the same torus also proves why it is not
novelty-grade Q004 closure: this is an ordinary ring-class presentation of the
known pairing mechanism, not a fourth one.

= Empirical validation

Every positive claim about the two elementary transfers and their ring-class
composition is backed by an end-to-end toy run, and every negative probe by an
exhaustive enumeration. #ref(<tab:val>) collects the parameters; the scripts
recover fixed seeded logarithms and log the work actually performed.

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: (left, left, left, left),
    table.hline(stroke: 0.7pt),
    table.header([*Transfer / probe*], [*Parameters*], [*What is measured*], [*Status*]),
    table.hline(stroke: 0.5pt),
    [Additive (anomalous)], [7 curves, $101 <= p <= 6421$, $r = p$],
      [$hash E = p$, 5 scalar-homomorphism checks/curve, seeded log recovered],
      [validated],
    [Pairing (MOV/Tate)], [7 subgroups, $(p, r)$ from $(43, 11)$ to $(8011, 2003)$, $k = 2$],
      [order + $k$ checks, 4 bilinearity checks/curve, seeded log recovered],
      [validated],
    [Pairing to ring class], [$(p,r)=(43,11),(211,53),(331,83)$],
      [all $(p+1)/2$ classes, injective source image, Gaussian-gcd log recovery],
      [validated],
    [Maximal Kummer character], [10 primes, $3 <= r <= 31$],
      [split separator, exact character order, every scalar log recovered],
      [validated],
    [Buell reduction], [10 reductions, $23 <= p <= 59$, $13 <= r <= 37$, 218 points],
      [distinct lifted discriminants, points hitting model $cal(D)$],
      [negative],
    [CM class labels], [8 $j = 1728$ curves, $13 <= p <= 421$, 368 points],
      [distinct CM/annihilator/kernel/Vélu labels per subgroup],
      [negative],
    [Exact-order census], [$abs(Delta) <= 200000$, primes $3 <= r <= 43$],
      [least $abs(Delta)$ with $r divides h(Delta)$, exact-order form],
      [existence only],
    [Canonical residue rebasing], [subgroups in $FF_p^times$, $p <= 41$],
      [subgroup-sum certificate, all target primes below $100$],
      [negative],
    table.hline(stroke: 0.7pt),
  ),
  caption: [Validation audit. Positive rows recover a fixed known logarithm and
  confirm the homomorphism; negative rows exhaust a toy family and record the
  obstruction. Parameters and every recovered value are in the cited CSVs.],
) <tab:val>

== The two transfers scale as predicted

#tag("EMPIRICAL", detail: "Windows 11, Python 3.13.4, 50 timing repeats") The
median additive-map time fits a work exponent of $1.050508$ against lifted
group-operation count, and the affine Tate map fits $1.052569$ against
Miller-line count times field bit length, with all log-residuals stored in
`run_transfers_full_20260722_scaling.csv`. #ref(<fig:scaling>) shows the fits.
#tag("PROVED") The additive evaluator uses double-and-add for the scalar $p$ and
so $O(log p)$ lifted operations, with recorded counts rising from $10$ to $18$;
the Tate map uses an $O(log r)$ Miller loop, counts rising from $5$ to $17$.
#tag("PROVED") Critically, the toy multiplicative logarithms are solved by BSGS
of width $ceil(sqrt(r))$, not index calculus, so the timings validate the *map
and recovered answer* but do *not* establish the finite-field subexponential
asymptotic that requirement (4) invokes in principle — a limitation we mark
rather than hide.

#fig("/figures/P1.5/scaling.svg", width: 100%, caption: [
  Measured median evaluator time versus the explicit work predictor for the
  additive lift, the affine Tate map, and the toy target BSGS solver, with the
  recorded power-law fits (dashed). Fit exponents $1.0505$, $1.0526$, $0.4897$
  are read directly from the experiment driver. Source:
  `run_transfers_full_20260722_scaling.csv`.
]) <fig:scaling>

== The naive class-group formula does not even land in one group

#tag("EMPIRICAL", detail: "10 reductions, 218 nonzero points") Applying the
explicit Buell point-to-form formula to canonical integer representatives of a
finite-field point produces, on almost every point, a *different* lifted
discriminant $cal(D) + k_Q p$: complete enumeration found $218$ distinct lifted
discriminants — one per point — and only two equal to the model discriminant,
with every discrepancy divisible by $p$
(`probe_buell_reduction_full_20260722.csv`). #ref(<fig:buell>) shows this per
subgroup. #tag("PROVED") Since binary quadratic forms of different discriminants
represent classes of different orders, the outputs do not share a target group;
forcing a fixed discriminant means solving the integral curve equation exactly,
which returns to the excluded dense-lift branch.

#fig("/figures/P1.5/buell.svg", width: 80%, caption: [
  Canonical Buell reduction over ten toy prime-order subgroups: nearly every
  nonzero point yields its own lifted discriminant (blue), and almost none hit
  the fixed model discriminant (orange). The map does not land in one class
  group. Source: `probe_buell_reduction_full_20260722.csv`.
]) <fig:buell>

== Small exact-order targets exist, but not uniformly

#tag("EMPIRICAL", detail: "exhaustive |Delta|<=200000, primes 3<=r<=43") For
every tested prime the least discriminant with $r divides h(Delta)$ in fact had
$h(Delta) = r$, with $abs(Delta) \/ r^2 in [0.684711, 2.555556]$
(`probe_exact_order_targets_full_20260722.csv`); each carries a nonprincipal
reduced form of exact order $r$. #ref(<fig:window>) contrasts these succinct
census targets with the self-certifying family
$Delta_r = 1 - 4 dot 2^r$, which yields a provable exact order-$r$ ideal class
$frak(a) = (2, alpha)$ but has $Theta(r)$ discriminant bits and violates the
input budget. #tag("PROVED") The census locates each target by exhaustive
class-number search, whose cost is not polynomial in $n$; it demonstrates
small-target *existence*, not a uniform growing-family constructor.
#tag("CITED") Prescribed-order existence theorems @lim2016 @ouyangsong2024
@chakrabortyhoque2020 use $n$-th-power discriminant families or ineffective
thresholds; #tag("EMPIRICAL", detail: "bounded primary-source search 2026-07-22")
no checked theorem supplied a uniform polynomial-bit exact-order constructor.

#fig("/figures/P1.5/window.svg", width: 72%, caption: [
  Target discriminant bit length versus prime $r$. The self-certifying
  $1 - 4 dot 2^r$ family (red) grows linearly in $r$ and fails the input budget;
  the census least $abs(Delta)$ with $r divides h(Delta)$ (blue) tracks the
  window floor $2 log_2 r + 1$ (dashed) but is found only by exhaustive search.
  Source: `probe_exact_order_targets_full_20260722.csv`.
]) <fig:window>

= Restricted classification and quadratic class-target factorization

We can now state what is settled.

#keybox(title: "Restricted classification")[
  Let $C = ⟨ P ⟩$ have prime order $r$ and consider a transfer family.
  #tag("PROVED") (1) If the source is available only through a random generic
  encoding with $r^(o(1))$ queries, no transfer exists. (2) If the target is a
  smooth proper algebraic group and the evaluator uses fewer than $r$ rational
  branches, it is one global homomorphism with trivial or elliptic-isogenous
  image. (3) If the target is affine and the evaluator is piecewise rational with
  $B$ branches of pole degree $<= D$, then $max(1, D) B^2 >= r \/ 4$, and a
  rational circuit obeys $d + 2 b >= n - O(log n)$. (4) Finite/local class
  targets are trivial and function-field ones are Jacobians; only a global
  number-field order is genuinely distinct. #tag("CITED") The anomalous, pairing,
  and qualifying Weil-descent transfers occupy the three known exits: a
  non-rational lift, a high-degree short-program pairing, and the proper/geometric
  side.
]

#tag("PROVED") The former literal positive checklist is met by the
pairing-to-ring-class theorem: it accepts ordinary finite-field point
encodings, outputs canonical reduced ideal classes of one fixed polynomial-bit
discriminant, is nonzero and homomorphic, and admits the required target
logarithm. #tag("PROVED") Its factorization through $mu_r$, together with the
polynomial map back to that torus, places it inside the established pairing
mechanism and prevents it from closing novelty-grade Q004.

#tag("CITED") The first attempted strengthening of this control is also prior
art. Huehnlein--Takagi reduce the class-number-one nonmaximal-order DLP to a
finite-field DLP @huehnleintakagi1999, while Castagnos--Laguillaumie give the
effective isomorphism between a general conductor kernel and its finite
residue quotient, including the inverse from reduced ideals
@castagnoslaguillaumie2009. Kopp--Lagarias place the order-change sequence in
a general ray-class framework @kopplagarias2024. Thus effective conductor
extraction is a control, not the missing discovery.

#tag("PROVED") A source-side theorem does survive. Let $E / FF_p$ be
ordinary, let $P$ have prime order $r != p$, put
$K = op("End")(E) ⊗ QQ$, and assume
$r > h(cal(O)_K)$ and $r > 2 sqrt(p) + 2$. If the target is an order in $K$
whose conductor is supported only on $p$ and $r$, then every nonzero transfer
has one of two outcomes. Its $r$-local projection has an explicit
$FF_r$ logarithm and therefore recovers the source scalar in polynomial time;
or its $p$-local projection forces $r divides p-1$. Since also
$r divides p+1-t$, Hasse forces $t=2$, so the source already has embedding
degree one. This theorem permits arbitrary coordinate, lift, valuation,
branching, and direct-form evaluators.

#tag("PROVED") Consequently a still-genuine transfer into an order of the
source CM field must use an external conductor prime $ell$ satisfying
$r divides ell-chi_K(ell)$, or survive in the maximal-order component. In the
split case $ell >= 2r+1$; in the inert case $ell >= 2r-1$.

The residual looks wider than it is. Its conductor and maximal components are
both residue characters.

#theorem(name: "quadratic class-target factorization")[
  #tag("PROVED", detail: "GRH only for uniform short-prime setup") Let
  $r >= 5$ be prime and let $h$ have exact order $r$ in
  $op("Pic")(cal(O)_f)$, where
  $cal(O)_f=ZZ+f cal(O)_K$ is an explicit imaginary-quadratic order whose
  maximal discriminant, conductor, and conductor factorization are public.
  There is a target-side homomorphism $Lambda_h$, nonzero on $h$, into one of
  $
    FF_ell^times, quad
    FF_(ell^2)^times \/ FF_ell^times, quad
    (FF_r,+), quad
    mu_r(FF_q).
  $
  Evaluation is polynomial in the target bit length. In the last case
  $q equiv 1 mod r$ splits in $K$; a separating $q$ exists unconditionally,
  and under GRH it can be found in Las Vegas expected-polynomial time with
  $log q=O(log r+log(log abs(D_K)+2))$.
]

#proof[
  #tag("CITED") The conductor exact sequence @conradconductor
  $
    (cal(O)_K \/ f cal(O)_K)^times \/ (ZZ \/ f ZZ)^times
    -> op("Pic")(cal(O)_f) -> op("Cl")(cal(O)_K) -> 1
  $
  is effective on its kernel @castagnoslaguillaumie2009. Since imaginary
  quadratic units have order dividing six, they contribute no $r$-torsion.
  If $h$ dies maximally, one nonzero CRT component is therefore a tame split
  or inert finite-field torus, or a wild principal-unit $FF_r$ line.

  Otherwise its maximal projection $bar(h)$ has exact order $r$. Choose
  $frak(a)$ representing it and write
  $frak(a)^r=(alpha)$. The virtual-unit exact sequence identifies
  $op("Cl")(cal(O)_K)[r]$ with the classes
  $alpha K^(times r)$ whose finite valuations are divisible by $r$; the unit
  ambiguity vanishes because raising to the $r$-th power is an automorphism of
  $cal(O)_K^times$. Thus $alpha$ is canonical modulo $r$-th powers and is not
  itself an $r$-th power.

  Put $M=K(zeta_r)$. Restriction remains injective on
  $K^times \/ K^(times r)$ because $[M:K]$ divides $r-1$ and
  corestriction after restriction is multiplication by $[M:K]$. Hence
  $M(root(r, alpha)) \/ M$ is a nontrivial Kummer extension. Chebotarev gives
  infinitely many rational primes splitting in $M$ with nontrivial Kummer
  Frobenius. For a selected $frak(q)$ above such a $q$,
  $
    lambda_(frak(q))([frak(a)])
    = alpha^((q-1)\/r) mod frak(q) in mu_r(FF_q)
  $
  is nonzero and therefore injective on the prime-order line.

  Expanding $alpha$ would be exponential. Instead, binary ideal powering
  reduces after each of $O(log r)$ multiplications and records each relative
  generator in a compact power-product graph @vollmer2003
  @jacobsonsawillawilliams2006. Hensel-lifting the selected square root of
  $D_K$ evaluates every compact factor locally, cancels its recorded
  $frak(q)$-valuation, and computes the unit residue by repeated squaring.
  This is polynomial without expanding $alpha$.

  Finally, the normal closure
  $N=K(zeta_r,root(r,alpha),root(r,bar(alpha)))$ has degree $O(r^3)$ and
  $log abs(op("Disc") N)=O(r^3(log abs(D_K)+log r))$: the virtual-unit
  condition makes the Kummer layer unramified away from primes above $r$.
  Effective Chebotarev @lagariasodlyzko1977 and the prescribed-Artin bound
  @bachsorenson1996 give the stated GRH size and Las Vegas search bounds.
]

#tag("PROVED") For any source evaluator $phi$ and $h=phi(P)$, the theorem gives
$
  Lambda_h(phi(x P))=Lambda_h(h)^x
$
in a multiplicative branch, or $x Lambda_h(h)$ in the additive branch.
Therefore an ordinary imaginary-quadratic class presentation cannot be an
independent fourth endpoint. If the composite is not anomalous or
MOV/Frey–Rück, its novelty already lies in a direct source-to-finite-field
character; the class layer is removable. This does not prove that $phi$ cannot
exist and does not claim that every resulting character is pairing-derived.

#tag("CITED") Virtual units and Kummer pairings are classical class field
theory; a modern explicit Selmer presentation appears in
@breenvarmavoight2023. #tag("EMPIRICAL", detail: "bounded primary-source search through 2026-07-23")
The checked literature contains the classical ingredients and the
Hühnlein–Takagi conductor reduction, but no source found in this audit states
the full effective conductor/maximal prime-order dichotomy above. The novelty
claim is therefore the repository-original synthesis, not any ingredient.

#tag("EMPIRICAL", detail: "ten exact-order targets, all scalars") On the
A019 exact-order test family
$D_r=1-4 dot 2^r$, $frak(a)=(2,omega)$, $frak(a)^r=(omega)$, the new probe
finds a nontrivial split-prime character for
$r=3,5,7,11,13,17,19,23,29,31$ and recovers all $r$ scalar logarithms. The
nontrivial values certify a nonzero maximal projection in those ten cases.
The order discriminant is not proved fundamental for every prime $r$, so
A019 is not claimed as an infinite maximal-order family. Instead, Lim's
prescribed-order theorem @lim2016 supplies rigorous infinitude: for every
fixed odd prime $r$, infinitely many imaginary quadratic fields have a
maximal ideal class of exact order $r$, and A028 gives infinitely many
separators for each. Those maximal-order results do not by themselves solve
the separate succinct-target SG-30 problem. The wild conductor branch does.

#pagebreak(weak: true)

== A uniform succinct exact-order target

#theorem(name: "uniform wild ring-class target")[
  #tag("PROVED") For every odd prime $r$, put
  $
    cal(O)_r=ZZ+r^2 ZZ[i], quad Delta_r=-4r^4.
  $
  The primitive reduced form
  $
    F_r=[r^2,2r,r^2+1]
  $
  has exact order $r$ in $op("Pic")(cal(O)_r)$. The pair
  $(Delta_r,F_r)$ and an exact-order certificate are computable
  deterministically in time polynomial in $log r$, and
  $log_2 abs(Delta_r)=2+4log_2 r$. On the generated subgroup, the target
  logarithm is computable in polynomial time through the wild conductor
  coordinate.
]

#proof[
  #tag("CITED") Since $op("Cl")(ZZ[i])=1$, the conductor exact sequence
  @conradconductor identifies $op("Pic")(cal(O)_r)$ with
  $
    (ZZ[i]\/r^2 ZZ[i])^times
    \/
    ((ZZ\/r^2 ZZ)^times dot ZZ[i]^times).
  $
  Let $z_r=1+r i$. It is a unit modulo $r^2$, and the binomial theorem gives
  $z_r^r equiv 1 mod r^2$. Its residue is nontrivial in the displayed
  quotient: multiplication of a rational unit by one of
  $plus.minus 1, plus.minus i$ has a zero real or imaginary coordinate,
  whereas $1+r i$ has neither. Thus its image has exact order $r$.

  The contraction map sends $z_r$ to
  $
    z_r ZZ[i] inter cal(O)_r
    =[1+r^2,-r^3+r^2 i],
  $
  whose form is $[1+r^2,2r^3,r^4]$. One integral shift by $-r$, followed by
  the proper swap, gives
  $
    [1+r^2,2r^3,r^4]
    tilde.equiv [1+r^2,-2r,r^2]
    tilde.equiv [r^2,2r,r^2+1].
  $
  The last form is primitive and reduced. More generally,
  $(1+r a i)(1+r b i) equiv 1+r(a+b)i mod r^2$, so these residues form an
  additive $FF_r$ line and their logarithm is $1+r a i mapsto a$. The effective
  conductor inverse @castagnoslaguillaumie2009 recovers that coordinate from
  a form in the subgroup. All displayed integers have $O(log r)$ bits.
]

#tag("CITED") The conductor sequence, contraction, effective inverse, and wild
principal-unit filtration are classical; their existence is not a new
ingredient. #tag("PROVED") The repository-original contribution here is the
extraction of the closed reduced family, exact-order certificate, and
$Theta(log r)$ SG-25 bit audit. This theorem closes SG-30 positively and
unconditionally. It does not construct a source point-to-class evaluator and
therefore is not a fourth Q004 transfer mechanism.

The target nevertheless gives an exact complexity certificate. Its class
number is
$
  r(r-chi_(-4)(r))\/2,
$
which contains exactly one factor of $r$. Hence the displayed wild line is
the unique Sylow $r$-subgroup. #tag("PROVED") A polynomial-time nonzero
evaluator from any prime-order source into this class group exists if and
only if source ECDLP is polynomial-time solvable: one direction applies the
wild logarithm; the other computes $x$ and reduces
$[1+r^2x^2,2r^3x,r^4]$. Thus “find the missing map” is precisely the hard
problem, not a remaining target-construction step.

== Arbitrary-evaluator affine endpoints

#theorem(name: "same-characteristic affine collapse")[
  #tag("PROVED") Let $p >= 5$ be prime,
  $C=⟨ P ⟩ subset E(FF_p)$ have prime order $r$, and let an
  arbitrary nonzero evaluator
  $
    psi:C -> H(FF_(p^e))
  $
  land in an affine algebraic group with an explicit faithful representation
  $rho:H arrow.hook op("GL")_m$, where
  $e m=(log r)^(O(1))$. No rational-map hypothesis is imposed. If $r=p$, the
  curve has trace one and one evaluator call plus matrix linear algebra
  recovers the source scalar. If $r != p$, then
  $
    op("ord")_r(p) <= e m,
  $
  so the source is already in the MOV/Frey–Rück regime.
]

#proof[
  Put $M=rho(psi(P))$. Faithfulness gives $M != I$ and homomorphy gives
  $M^r=I$.

  If $r != p$, then $X^r-1$ is separable, so $M$ is semisimple. It has an
  eigenvalue $zeta != 1$ of exact order $r$. The minimal polynomial of
  $zeta$ over $FF_(p^e)$ divides the degree-$m$ characteristic polynomial of
  $M$, hence $zeta in FF_(p^(e s))$ for some $s <= m$. Therefore
  $op("ord")_r(p)$ divides $e s$ and is at most $e m$. Equivalently, this
  follows immediately from
  $
    hash op("GL")_m(FF_(p^e))
    =p^(e m(m-1)\/2) product_(j=1)^m (p^(e j)-1).
  $
  The standard pairing reduction @mov @freyruck applies over polynomial
  extension degree.

  If $r=p$, write $M=I+N$ with $N != 0$ nilpotent. The powers
  $I,N,...,N^(d-1)$ below the nilpotency index are linearly independent.
  Gaussian elimination constructs a functional $lambda$ with
  $lambda(N)=1$ and $lambda(N^j)=0$ for $j >= 2$. For $Q=x P$, the binomial
  expansion of $M^x$ then gives
  $
    x=lambda(rho(psi(Q))-I).
  $
  Finally $p divides hash E(FF_p)=p+1-t$ gives $t equiv 1 mod p$, while
  Hasse and $p>=5$ give $abs(t)<p$; hence $t=1$.
]

The theorem is evaluator-independent and permits disconnected and
noncommutative targets. #tag("CITED") The matrix facts are standard, and the
Cartier-dual interpretation of a multiplicative character is the dual
isogeny exact sequence @milneav; the repository contribution is their use as
an arbitrary-subgroup-evaluator endpoint theorem.

#tag("PROVED") Combining this result with the quadratic factorization gives
an exhaustive ordinary-class trichotomy. An evaluator either (i) exposes an
additive $FF_r$ character and solves source ECDLP in polynomial time; (ii)
exposes a multiplicative character in source characteristic and forces MOV;
or (iii) gives
$
  C -> mu_r(FF_(ell^d)), quad ell != p.
$
#tag("CONJECTURE", detail: "the remaining unrestricted endpoint") No
polynomial-time construction or unconditional coordinate-aware lower bound
is known here for the last cross-characteristic representation converter.
Generic-source and rational-map theorems do not close that bit-level problem.

== Cross-characteristic lift barrier

The obvious way to attack the remaining converter is to lift the source
$r$-torsion and reduce it again in characteristic $ell$. The following
theorem separates the easy same-prime lift from the missing second-prime
choice.

#theorem(name: "lift-and-specialize barrier")[
  #tag("PROVED") Let $r != p$ be prime.

  (i) If $cal(E)$ is an elliptic curve over a local Artinian ring $R$ with
  residue field $k$ of characteristic $p$ and nilpotent maximal ideal, then
  reduction induces
  $
    cal(E)(R)[r] -> E(k)[r]
  $
  as an isomorphism. Thus every source $r$-torsion point has a unique,
  homomorphic same-prime lift.

  (ii) If $C$ and a second-fiber group $T$ both have order $r$, the
  homomorphic sections of $C times T -> C$ are exactly
  $
    s_chi(Q)=(Q,chi(Q)), quad chi in op("Hom")(C,T).
  $
  There are $r$ sections, and their nonzero target components are precisely
  the injective converters $C -> T$.

  (iii) A dense explicit global bridge materializing an order-$r$ point over
  a number field $F$ has degree $2^(Omega(log r))$ in the standard cases. For
  a CM lift, $[F:QQ] >= (r-1)/3$ for all sufficiently large $r$; for a curve
  defined over $QQ$, $[F:QQ] >= (r-1)/2$ when $r>=11$ and $r$ is neither
  $13$ nor $37$.
]

#proof[
  For (i), the reduction kernel has a finite filtration by additive
  residue-field groups. Multiplication by $r$ is invertible on every quotient
  and therefore on the kernel. Correct any lift $tilde(Q)$ by the unique
  kernel element whose $r$-multiple is $[r]tilde(Q)$. Uniqueness proves both
  injectivity and homomorphy.

  For (ii), every section has a unique expression
  $Q |-> (Q,chi(Q))$, and it is a homomorphism exactly when $chi$ is.
  Since $op("Hom")(C,T) approx FF_r$, the count and zero/nonzero alternatives
  follow. The shears $(Q,t) |-> (Q,t+eta(Q))$ act simply transitively on the
  sections, so the source projection alone distinguishes none of them.

  For (iii), a materialized bridge contains an $F$-rational point of exact
  order $r$. The CM-point degree theorem of
  @clarkcookstankewicz2009 gives the first bound, and
  @lozanorobledo2013 gives the second. Both are exponential in
  $n=ceil(log_2 r)$.
]

#tag("CITED") The general four-way lifting program and its roadblocks were
already surveyed by Silverman @silvermanlifting2009; canonical lifts in
families are treated by Borger--Gurney @borgergurney2019. Huang--Raskind's
global-duality signatures are randomized polynomial-time equivalent to the
corresponding DLP @huangraskind2007. The repository contribution is the exact
SG-39 synthesis above, not any of these ingredients.

#tag("PROVED") Same-prime Hensel or canonical lifting only re-encodes the
source. CRT does not select a useful second component: selecting one is the
converter itself. A canonical/Deuring or rational dense global torsion field
is exponentially too large. #tag("CONJECTURE", detail: "remaining boundary")
A direct bit-level evaluator can avoid materializing any global torsion
point, so the theorem does not close unrestricted SG-39.

== Canonical-residue and EDS rebasing barriers

The remaining bit-level interface still contains a tempting scalar recipe:
compute a same-characteristic multiplicative label, choose its least positive
integer representative, and reduce that integer in a second characteristic.
The next theorem excludes the recipe without a generic or rational-map
hypothesis.

#theorem(name: "canonical-residue rebasing barrier")[
  #tag("PROVED") Let $p$ and $ell$ be distinct primes, let $r>1$ be prime,
  and let $H=angle(a) subset FF_p^times$ have order $r$. For
  $0 <= j < r$, let $z_j in {1,...,p-1}$ be the least positive representative
  of $a^j$. The labelled reduction
  $
    a^j |-> z_j mod ell
  $
  is not a nonzero homomorphism $H -> FF_ell^times$.

  The same conclusion holds for a target $mu_r(FF_(ell^d))$ if the output is
  the scalar $z_j mod ell$ embedded in the prime subfield.
]

#proof[
  Suppose the map is nonzero. Its prime-order source makes it injective, so
  its image has order $r$ and $r divides ell-1$; hence $ell >= r+1$.
  Put $S=sum_(j=0)^(r-1) z_j$. A nontrivial multiplicative subgroup is the
  full root set of $X^r-1$, so its elements sum to zero. The source and target
  multiplication tables therefore give
  $
    p divides S quad "and" quad ell divides S.
  $
  Since $p != ell$, this says $p ell divides S$. But least positivity gives
  $
    0 < S <= r(p-1) < r p < p ell,
  $
  a contradiction. A scalar output in an extension field remains in
  $FF_ell^times$, so the same argument applies.
]

#tag("PROVED") The coordinatewise extension-field version has a sharp
necessary condition. Fix a basis of $K/FF_p$, write every element of an
order-$r$ subgroup with canonical coefficients
$0 <= z_i(h)<p$, and reinterpret the same coefficient vectors in a field
over $FF_ell$. If this is a nonzero homomorphism, then
$
  ell < r quad "and" quad op("ord")_r(ell) <= [K:FF_p].
$
Indeed, each coordinate sum $S_i=sum_(h)z_i(h)$ is divisible by both $p$ and
$ell$. At least one is positive and every one is below $r p$, forcing
$ell<r$; the target order gives the embedding-degree inequality.

This also clarifies why a point-computable elliptic-divisibility-sequence
label is not yet a transfer.

#theorem(name: "Ward-recurrence incompatibility")[
  #tag("PROVED") Let $K$ be a field and $r>=7$ prime. Nonzero values
  $W_j$, indexed by $j in ZZ/r ZZ$ away from zero, cannot simultaneously
  satisfy the Ward recurrence
  $
    W_(m+n) W_(m-n)
    = W_(m+1) W_(m-1) W_n^2
      - W_(n+1) W_(n-1) W_m^2
  $
  and be the restriction of a character $ZZ/r ZZ -> K^times$.
]

#proof[
  A character has $W_j=u^j$ for a unit $u$. At $(m,n)=(2,3)$ all displayed
  indices are nonzero modulo $r$. The recurrence's left side is
  $u^5 u^(-1)=u^4$, while its right side is
  $u^3 u u^6-u^4 u^2 u^4=u^10-u^10=0$, contradicting $u^4 != 0$.
]

#tag("CITED") Lauter--Stange show that a perfectly periodic EDS term can be
computed from the point $[j]P$ without knowing $j$ @lauterstange2009; they do
not assert that this label is a homomorphism, and their finite-field DLP
equations recover Tate/MOV/Frey--Ruck in the cases where those attacks apply.
Shipsey--Swart obtain a genuine same-characteristic division-polynomial
homomorphism when $hash E(FF_q)=q-1$ and identify it as an alternative MOV
attack @shipseyswart2008. The first theorem above proves that even a genuine
prime-field character cannot be canonically rebased to a second prime.

#tag("PROVED") For an arbitrary integer label $L:C->ZZ$ with $L(0)=1$,
reduction modulo $ell$ is multiplicative exactly when $ell$ divides every
defect
$
  L(Q+R)-L(Q)L(R).
$
This gives an exact finite falsifier for any proposed scalar label but not a
uniform circuit lower bound. #tag("CONJECTURE", detail: "remaining boundary")
A program emitting several extension-field coordinates and mixing source
bits or carries nonlinearly is outside both the subgroup-sum and EDS
arguments. It remains the unrestricted SG-39 residual.

== Cyclotomic character-torsor barrier

The previous exclusions still leave the possibility that two useful local
fibers are specializations of one common finite algebraic character. The next
theorem classifies that entire naturality route.

#theorem(name: "cyclotomic character torsor")[
  #tag("PROVED") Let $r$ be an odd prime, put $R=ZZ[1/r]$, and let $C_r$ be
  the constant cyclic group scheme over $R$. Fiberwise nonzero homomorphisms
  $C_r -> mu_r$ are represented by
  $
    X_r = op("Spec")(R[T]/(Phi_r(T))).
  $
  The scheme $X_r/R$ is finite etale of degree $r-1$ and is a torsor under
  $(ZZ/r ZZ)^times$, acting by $zeta |-> zeta^a$. It has no $R$-point.
  Consequently there is no parameter-free nonzero character choice
  compatible with arbitrary base change.
]

#proof[
  A homomorphism is determined by $zeta=chi(1)$ and the relation
  $zeta^r=1$. Because $r$ is prime and invertible on $R$, a fiberwise
  nonzero map is exactly a primitive root, hence exactly a root of
  $Phi_r(T)=1+T+...+T^(r-1)$. This proves representability. The derivative
  $r T^(r-1)$ is invertible at every root, so $X_r$ is finite etale; its
  degree is $deg Phi_r=r-1$. Exponentiation by nonzero residues acts freely
  and transitively on every geometric fiber. Finally the only torsion units
  of $ZZ[1/r]$ are $plus.minus 1$, neither a primitive odd-$r$ root. The
  final naturality statement is Yoneda's lemma.
]

#theorem(name: "dense cyclotomic bridge barrier")[
  #tag("PROVED") If a nonzero finite locally free $R$-algebra $A$ supplies an
  $A$-point of $X_r$, then
  $
    op("rank")_R A >= r-1 = 2^(Omega(log r)).
  $
]

#proof[
  The point supplies $zeta in A$ with $Phi_r(zeta)=0$. After tensoring with
  $QQ$, it gives a unital map
  $
    QQ[T]/(Phi_r(T)) = QQ(zeta_r) -> A ⊗_R QQ.
  $
  The source is a field, so the map is injective. Its degree is $r-1$,
  proving the rank bound.
]

#tag("PROVED") For a prime $q != r$, Frobenius acts on primitive roots by
$zeta |-> zeta^q$. Hence every factor of $Phi_r$ over $FF_q$ has degree
$op("ord")_r(q)$, and a root exists over $FF_(q^e)$ exactly when that degree
divides $e$. Choosing roots in source and target characteristics therefore
gives only
$
  zeta_p^x |-> zeta_ell^x.
$
For an oriented source $(C,P)$ the corresponding mathematical character is
$x P |-> zeta_ell^x$. Computing it from the standard coordinates of $x P$ is
the SG-39 representation conversion itself.

#tag("CITED") Milne's diagonalizable-group equivalence and cyclotomic degree
are the classical ingredients @milne2022 @milneant. Ganz compares standard
and logarithmic finite-field representations and relates Zech-logarithm
Boolean complexity to finite-field DLP @ganz1996. Verheul and Moody give
hard-problem consequences for reverse homomorphisms in pairing-equipped
same-characteristic settings @verheul2001 @moody2008. The contribution here
is the exact SG-39 synthesis and naturality no-go, not a claim that these
ingredients are new.

#tag("CONJECTURE", detail: "remaining boundary") The dense qualifier is
essential: $Phi_r$ has a succinct symbolic description, and an arbitrary
Boolean circuit on the chosen source and target encodings need not commute
with base change. A035 closes the natural finite/local algebraic mechanism,
not unrestricted SG-39.

== Frobenius-orientation barrier

A035 does not apply to a program deliberately tied to one concrete target
encoding. There is nevertheless a sharper symmetry obstruction that makes no
assumption about the program's internal circuit.

Let
$
  K=FF_(ell^d), quad
  Gamma=op("Gal")(K\/FF_ell),
  quad F(z)=z^ell.
$
Let $D$ denote every public target-orientation datum used by the evaluator:
distinguished field elements, a basis generator, a primitive root, or any
finite tuple on which $Gamma$ acts. Write
$
  Gamma_D={sigma in Gamma : sigma D=D}.
$
A map $psi_D:C -> K^times$ is *$D$-canonical* if
$
  sigma(psi_D(Q))=psi_D(Q)
$
for all $sigma in Gamma_D$ and $Q in C$. This condition permits arbitrary
branching, bit operations, and carries. It says only that re-presentations
fixing all declared data cannot change the output.

#theorem(name: "Frobenius-orientation barrier")[
  #tag("PROVED") Put $f=op("ord")_r(ell)$. If a $D$-canonical map
  $
    psi_D:C -> mu_r(K)
  $
  is a nonzero group homomorphism, then
  $
    f divides abs(Gamma dot D).
  $
  Equivalently, if
  $
    s=[K^(Gamma_D):FF_ell]=[Gamma:Gamma_D],
  $
  then $f divides s$, and the image already lies in $FF_(ell^s)$.
]

#proof[
  The element $g=psi_D(P)$ has exact order $r$. Every element of $Gamma_D$
  fixes $g$, so $g in K^(Gamma_D)=FF_(ell^s)$. Hence
  $r divides ell^s-1$, which is equivalent to $f divides s$.
  Orbit--stabilizer gives $s=[Gamma:Gamma_D]=abs(Gamma dot D)$.
]

#tag("PROVED") In particular, if every public datum is $FF_ell$-rational,
then a nonzero character requires $r divides ell-1$; for $ell<r$ this is
impossible. More generally, data with Frobenius orbit smaller than
$op("ord")_r(ell)$ cannot orient the SG-39 output. This is an
arbitrary-algorithm result within the stated presentation-covariance
interface, not a rational or algebraic-map bound.

#theorem(name: "Frobenius-symmetric norm collapse")[
  #tag("PROVED") Assume $f=op("ord")_r(ell)>1$. For every
  $zeta in mu_r(FF_(ell^f))$,
  $
    N_(FF_(ell^f)\/FF_ell)(zeta)=1.
  $
  Consequently every Frobenius-invariant algebraic character of
  $op("Res")_(FF_(ell^f)\/FF_ell) GG_m$ is trivial on this $r$-torsion.
]

#proof[
  The norm exponent is
  $
    1+ell+...+ell^(f-1)=(ell^f-1)/(ell-1).
  $
  Minimality of $f>1$ gives $ell mod r != 1$ and
  $ell^f equiv 1 mod r$, so the displayed quotient is zero modulo $r$.
  An invariant character has a constant exponent on the Frobenius-conjugate
  coordinates, hence is a power of the norm.
]

The orbit bound is sharp as a symmetry statement. If a primitive root
$zeta in mu_r(FF_(ell^f))$ is included in $D$, its orbit has exactly $f$
elements and the mathematical map $x P |-> zeta^x$ is $D$-canonical.
The theorem deliberately does not evaluate it from the coordinates of $x P$.

#tag("CITED") Lange--Winterhof prove Boolean degree and sparsity lower bounds
for bits and residues of the inverse finite-field discrete logarithm
@langewinterhofboolean2002 @langewinterhofboolean2003. Satoh proves full
degree and generic coefficient density for polynomial interpolation of the
reverse same-characteristic Verheul map, while explicitly separating density
from computational hardness @satoh2006verheul. Maurer--Raub's black-box
extension-field inversion requires field-homomorphic structure
@maurerraub2007. SG-39 is forward, cross-characteristic, and only
group-homomorphic on one order-$r$ subgroup, so none of these theorems closes
it. The repository-original content is the exact Frobenius-stabilizer
synthesis and boundary, not the classical fixed-field ingredients.

#tag("CONJECTURE", detail: "remaining boundary") A fully oriented standard
polynomial-basis circuit can have $abs(Gamma dot D)=d$, with $f divides d$.
It therefore lies exactly on the allowed side of the theorem. Constructing
such a circuit, or proving a lower bound that still applies when the full
orientation is public, remains the final ordinary-class SG-39 problem.

== Gauss-period local/global degree product

A final natural compression is to replace the oriented root by its Frobenius
trace. This produces a Gaussian period, but the missing degree moves to the
complementary cyclotomic subfield.

Let $G=(ZZ/r ZZ)^times$, let $H$ be a subgroup of $G$, and let $zeta$ be a
primitive complex $r$-th root. For a coset $a H$ define
$
  eta_(a H)=sum_(h in H) zeta^(a h).
$

#theorem(name: "exact Gauss-period stabilizer")[
  #tag("PROVED") The periods $eta_(a H)$ are distinct for distinct cosets
  $a H in G/H$. Consequently
  $
    op("Stab")_G(eta_H)=H,
    quad QQ(eta_H)=QQ(zeta)^H,
    quad [QQ(eta_H):QQ]=(r-1)/abs(H).
  $
]

#proof[
  If $eta_(a H)=eta_(b H)$, then $zeta$ is a root of
  $
    A(X)=sum_(u in a H) X^u-sum_(v in b H) X^v in ZZ[X].
  $
  The degree is at most $r-1$. Since the minimal polynomial is
  $Phi_r(X)=1+X+...+X^(r-1)$, either $A=0$ or $A=c Phi_r$ for a constant
  $c$. The constant coefficient of $A$ is zero, so $c=0$ in the second case
  as well. Thus the coefficient sets agree and $a H=b H$. The displayed
  stabilizer and degree follow from Galois correspondence.
]

#theorem(name: "local/global orientation-compression product")[
  #tag("PROVED") Let $ell != r$ be prime and put
  $
    f=op("ord")_r(ell), quad H={1,ell,...,ell^(f-1)}.
  $
  The smallest extension of $FF_ell$ containing $mu_r$ has degree $f$,
  while the corresponding characteristic-zero Frobenius period has degree
  $
    m=(r-1)/f.
  $
  Hence
  $
    f m=r-1.
  $
  In particular, the two explicit degrees cannot both be polynomial in
  $n=ceil(log_2 r)$.
]

#proof[
  The local statement is the definition of $op("ord")_r(ell)$. The subgroup
  generated by $ell$ has order $f$, so the preceding theorem gives the
  global degree. If $mu_r subset FF_(ell^d)$ then $f divides d$.
  Consequently polynomial target size forces
  $m >= (r-1)/op("poly")(n)=2^(n-O(log n))$, while polynomial $m$ forces
  exponential $f$ and hence exponential local extension degree.
]

For $bar(zeta) in mu_r(FF_(ell^f))$, the finite-field expression is exactly
$
  op("Tr")_(FF_(ell^f)\/FF_ell)(bar(zeta)^a)
  =sum_(j=0)^(f-1) bar(zeta)^(a ell^j).
$
Thus norm loses the character completely by the previous theorem, while
trace retains a period only by paying the complementary global degree.

#tag("CITED") Gauss-period fixed fields are classical. Feisel--von zur
Gathen--Shokrollahi develop their finite-field normal-basis role
@feiselgathenshokrollahi1999, and Bernstein gives an explicit
prime-conductor fixed-field and trace account @bernstein2023gaussperiods.
The repository-original claim is only the exact SG-39 degree-product
synthesis and no-go interpretation.

#tag("CONJECTURE", detail: "remaining boundary") A circuit retaining the
fully oriented primitive root need not take a trace or introduce a global
period field. A037 closes trace/Gaussian-period compression, not that final
oriented circuit.

== Translation-filter spectral barrier

We now keep the primitive root fully oriented. Let
$C=ZZ/r ZZ$, put $f=op("ord")_r(ell)$ and
$L=FF_(ell^f)$, and fix $zeta in mu_r(L)$. For a source feature
$u:C -> FF_ell$ define
$
  hat(u)(s)=sum_(j=0)^(r-1) u(j) zeta^(-s j).
$
Call $u$ *spectrally full* when $hat(u)(s) != 0$ for every
$s in C$.

#theorem(name: "dense translation filter")[
  #tag("PROVED") Let $u$ be spectrally full. If fixed coefficients
  $A_k in L$ satisfy
  $
    sum_(k=0)^(r-1) A_k u(j+k)=zeta^(a j)
  $
  for every $j in C$ and some $a != 0$, then
  $
    A_k=hat(u)(a)^(-1) zeta^(-a k)
  $
  for every $k$. In particular, all $r$ translated probes occur and the
  filter has exponential size in $ceil(log_2 r)$.
]

#proof[
  Put $B(s)=sum_k A_k zeta^(s k)$. The Fourier transform of the left side is
  $hat(u)(s) B(s)$, while the transform of $j |-> zeta^(a j)$ is $r$ at
  $s=a$ and zero elsewhere. Full spectrum therefore forces
  $B(a)=r/hat(u)(a)$ and $B(s)=0$ for $s != a$. Fourier inversion gives the
  displayed coefficient formula, and none of its entries is zero.
]

The identity indicator $u(0)=1$, $u(j)=0$ for $j != 0$ is spectrally full.
Thus even a fully oriented target-field Fourier lookup needs the complete
table.

For one base-field output coordinate, every nonzero linear functional on
$L$ is $x |-> op("Tr")_(L\/FF_ell)(b x)$ for some $b != 0$. The Fourier
support of
$
  j |-> op("Tr")_(L\/FF_ell)(b zeta^(a j))
$
is exactly the Frobenius orbit
$
  O_a={a,a ell,...,a ell^(f-1)}.
$
Let $g(O_a)$ be the longest cyclic run of consecutive residues outside this
orbit.

#theorem(name: "coordinate translation-filter bound")[
  #tag("PROVED") Let $u$ be spectrally full. Even allowing coefficients
  $A_k in L$, if
  $
    sum_k A_k u(j+k)
      =op("Tr")_(L\/FF_ell)(b zeta^(a j)), quad b != 0,
  $
  then
  $
    abs({k:A_k != 0})
      >= g(O_a)+1
      >= ceil((r-f)/f)+1.
  $
  Hence for $f=op("poly")(log r)$, computing even one nonzero base-field
  coordinate in this model needs $r/op("poly")(log r)$ translated probes.
]

#proof[
  Fourier deconvolution makes the coefficient transform
  $B(s)=sum_k A_k zeta^(s k)$ vanish outside $O_a$. Suppose the coefficient
  vector has $t$ nonzero positions $k_1,...,k_t$. If the complement contains
  the consecutive frequencies $s_0,...,s_0+t-1$, the zero equations have,
  after removing the nonzero column factors $zeta^(s_0 k_i)$, coefficient
  matrix
  $
    (zeta^(j k_i))_(0 <= j < t, 1 <= i <= t).
  $
  This is the Vandermonde matrix on the distinct elements $zeta^(k_i)$, so
  it is invertible and forces every coefficient to vanish, a contradiction.
  Thus $t>g(O_a)$. The $f$ orbit points divide the $r-f$ missing residues
  into $f$ cyclic runs, one of length at least $ceil((r-f)/f)$.
]

#tag("CITED") Frobenius-consistent finite-field Fourier spectra, native
orbit subfields, and optimal orbit-seed coordinates are treated directly by
Kumallagov--Sizikov--Zarubin @kumallagovsizikovzarubin2026. The trace
representation, irreducible cyclic-code language, and consecutive-zero
Vandermonde argument are classical. The repository-original statement is
only the SG-39 reduction from translated evaluations of an elliptic-source
feature to this filter and the resulting exponential probe bounds.

#tag("CONJECTURE", detail: "remaining boundary") These theorems use one
fixed scalar feature, linear postprocessing of its translates, and full
source-feature spectrum. Several features combined by multiplication or
branching, or a deliberately spectrally sparse tailored feature, remain
outside the model. This is now the exact fully oriented SG-39 boundary.

== Spectral-defect and resultant barrier

The sparse-feature escape can be quantified. For any
$u:C -> FF_ell$, let
$
  Z(u)={s:hat(u)(s)=0}, quad z=abs(Z(u)).
$
Let a desired output $v:C -> L$ have Fourier support $T$ of size $h$.

#theorem(name: "spectral-defect/tap product")[
  #tag("PROVED") Suppose
  $
    sum_k A_k u(j+k)=v(j)
  $
  for fixed $A_k in L$, and let $t=abs({k:A_k != 0})$. Then
  $
    T inter Z(u)=emptyset,
    quad t(z+h)>=r.
  $
  In particular, a character requires
  $t>=ceil(r/(z+1))$, while one trace coordinate requires
  $t>=ceil(r/(z+f))$.
]

#proof[
  With $B(s)=sum_k A_k zeta^(s k)$, deconvolution gives
  $hat(u)(s)B(s)=hat(v)(s)$. Intersection of $T$ with $Z(u)$ is therefore
  impossible, and $op("supp")B subset.eq T union Z(u)$. Put
  $w=abs(op("supp")B)<=z+h$. The $r-w$ zero frequencies of $B$ form $w$
  cyclic gaps, one of length at least $ceil((r-w)/w)$. If the coefficient
  vector had at most that many nonzero entries, consecutive zero equations
  would give an invertible Vandermonde matrix, as above. Hence
  $
    t>=ceil((r-w)/w)+1=ceil(r/w),
  $
  so $t w>=r$ and therefore $t(z+h)>=r$.
]

Thus polynomially many taps require exponentially many source spectral
zeros. It remains to ask whether ordinary lifted coordinates can acquire
such a defect in the target characteristic.

Let $w_0,...,w_(r-1) in ZZ$ be not all equal, put
$
  U(X)=sum_(j=0)^(r-1) w_j X^j,
$
and define
$
  R_w=op("Res")(Phi_r,U)
      =product_(s=1)^(r-1) U(zeta_CC^s).
$

#theorem(name: "lifted-feature exceptional-prime criterion")[
  #tag("PROVED") The integer $R_w$ is nonzero. For every prime
  $ell != r$, the reduction $u(j)=w_j mod ell$ has a nonzero-frequency
  Fourier zero over $overline(FF)_ell$ if and only if $ell divides R_w$.
  Its zero-frequency coefficient vanishes if and only if
  $ell divides S_w=sum_j w_j$. Hence, when $S_w != 0$, the feature is
  spectrally full for every $ell$ not dividing $r R_w S_w$. If
  $M=max_j abs(w_j)$, then
  $
    0<abs(R_w)<=(r M)^(r-1).
  $
]

#proof[
  If $U$ vanished at one nontrivial complex $r$-th root, its minimal
  polynomial $Phi_r=1+X+...+X^(r-1)$ would divide $U$. Since
  $deg U<=r-1$, all coefficients of $U$ would be equal, contrary to the
  hypothesis. Thus $R_w != 0$. Modulo $ell != r$, the polynomial $Phi_r$
  is separable and its roots are exactly the nontrivial $r$-th roots. It
  shares a root with $U$ exactly when their resultant vanishes modulo
  $ell$. The zero-frequency statement is $U(1)=S_w$. Finally every complex
  factor of the resultant has magnitude at most
  $sum_j abs(w_j)<=r M$.
]

The criterion is exact but not a uniform exclusion: an evaluator may
deliberately select a prime divisor of $R_w S_w$. It proves that such a
sparse-spectrum escape is arithmetically exceptional. The circulant
translate matrix satisfies $det C_w=plus.minus U(1)R_w$, giving a direct integer
certificate.

#tag("CITED") Tao proves the sharper support-sum uncertainty theorem over
$CC$ and records the cyclotomic minimal-polynomial lemma
@tao2005uncertainty. Emmrich--Kunis explain that the corresponding
all-minors assertion is not automatic in small finite characteristic, even
under primitive order @emmrichkunis2025. We therefore use only the
consecutive-zero Vandermonde/product bound valid for every $ell != r$.
Kumallagov--Sizikov--Zarubin supply the finite-field spectral descent
framework @kumallagovsizikovzarubin2026. The repository-original claim is
only the SG-39 defect/tap and exceptional-resultant synthesis.

#tag("CONJECTURE", detail: "remaining boundary") A polynomial-tap
single-feature escape now requires exponentially many holes at an
exceptional resultant prime. Several feature channels may still cancel one
another, and nonlinear multiplication or branching remains outside the
filter model.

== Multi-feature Galois-span barrier

The previous section leaves open cancellation among several channels. The
right invariant is no longer the zero set of one spectrum, but the rational
dimension of the entire probe span. Let $zeta$ be a primitive complex
$r$-th root and, for $a != 0$, put
$
  c_a=(zeta^(a j))_(j in ZZ/r ZZ).
$

#theorem(name: "rational multi-probe Galois-span bound")[
  #tag("PROVED") Let $v_1,...,v_t in QQ^r$. If
  $
    c_a in op("span")_(QQ(zeta)){v_1,...,v_t},
  $
  then
  $
    dim_QQ op("span")_QQ{v_1,...,v_t} >= r-1.
  $
  In particular, $t>=r-1$.
]

#proof[
  The rational span $W=op("span")_QQ{v_i}$ is fixed by
  $op("Gal")(QQ(zeta)\/QQ)$. Thus its scalar extension contains every
  conjugate $c_(a b)$ with $b in (ZZ/r ZZ)^times$. These are the $r-1$
  nontrivial vectors in the Fourier basis, so they are linearly independent
  over $QQ(zeta)$. Therefore
  $
    dim_QQ W
      =dim_(QQ(zeta)) W_(QQ(zeta))
      >=r-1.
  $
]

This statement allows arbitrary rational probes and arbitrary locations; it
does not assume translation structure or a single feature. Modular reduction
can lower the rank, but only at explicit primes.

#theorem(name: "fixed-span exceptional-prime obstruction")[
  #tag("PROVED") Let $v_1,...,v_t in ZZ^r$ have rational rank
  $d<r-1$. There is a primitive integral vector
  $lambda=(lambda_0,...,lambda_(r-1))$, supported on at most $d+1$
  coordinates, that annihilates every $v_i$ and for which
  $
    R_lambda
      =op("Res")(Phi_r, sum_j lambda_j X^j) !=0.
  $
  If $ell != r$, $bar(zeta)$ has order $r$ over
  $overline(FF)_ell$, and a primitive character vector
  $(bar(zeta)^(a j))_j$ lies in the
  $overline(FF)_ell$-span of the reduced probes, then
  $ell divides R_lambda$.

  If every probe entry has absolute value at most $M$, one may choose
  $
    abs(lambda_j)<=d! M^d,
    quad
    0<abs(R_lambda)
      <=((d+1)d! M^d)^(r-1).
  $
]

#proof[
  Choose $d$ independent probe columns and $d+1$ rows containing a nonzero
  maximal minor. The signed $d$-minors of the resulting
  $(d+1) times d$ matrix give a nonzero left-kernel vector; divide by its
  coefficient gcd and pad by zeros. Its support has size at most $d+1<r$,
  so it is nonconstant. The cyclotomic minimal-polynomial argument from the
  preceding theorem gives $R_lambda !=0$. If the modular character were in
  the reduced probe span, applying $lambda^T$ would give
  $
    sum_j lambda_j bar(zeta)^(a j)=0.
  $
  Hence $Phi_r$ and $sum_j lambda_j X^j$ share a root modulo $ell$, exactly
  when $ell divides R_lambda$. The numerical bounds follow from the
  determinant expansion and the product formula for the resultant.
]

#theorem(name: "finite-dictionary multi-feature barrier")[
  #tag("PROVED") Fix a finite dictionary
  $cal(V) subset ZZ^r$ and $t<=r-2$. There is an explicit nonzero integer
  $Delta_(cal(V),t)$ such that, for every prime
  $ell$ not dividing $r Delta_(cal(V),t)$, no primitive character vector lies
  in the extension-field span of any $t$ probes from $cal(V)$.
]

#proof[
  For each subset $S subset.eq cal(V)$ with $abs(S)<=t$, its rational rank is
  below $r-1$. Choose the nonzero obstruction resultant $R_S$ from the
  preceding theorem, taking $R_emptyset=1$, and put
  $
    Delta_(cal(V),t)
      =product_(S subset.eq cal(V), abs(S)<=t) R_S.
  $
  A modular containment by any allowed subset would force $ell divides R_S$,
  contradicting the hypothesis.
]

This closes arbitrary *linear* cancellation among a fixed finite dictionary
of integer-lifted coordinate, bit, equality, or valuation probes at every
nonexceptional target characteristic. The qualifier is necessary.
#tag("EMPIRICAL", detail: "exact order-11 certificate") For the order-$11$
subgroup of $y^2=x^3+x$ over $FF_43$, eight translated lifted $x/y$ probes
span $j mapsto zeta^j$ in characteristic $23$, with coefficient vector
$
  (17,8,10,17,12,20,2,21).
$
Their rational rank is eight; a primitive nine-supported annihilator has a
nonzero 317-bit cyclotomic resultant divisible by $23$. Thus no
characteristic-uniform $r-1$ lower bound is possible.

#tag("CITED") The decomposition
$QQ[C_r] tilde.eq QQ plus QQ(zeta_r)$ and its $r-1$-dimensional nontrivial
rational constituent are classical representation theory
@serre1977representations. Tao, Emmrich--Kunis, and
Kumallagov--Sizikov--Zarubin provide the neighboring cyclotomic and
finite-field Fourier context. The repository-original claim is only the
SG-39 fixed multi-probe/resultant synthesis.

#tag("CONJECTURE", detail: "remaining boundary") A converter may deliberately
choose an exceptional target prime, construct its feature dictionary as a
function of that prime, or combine probes nonlinearly or with branching.
These cases are not excluded by the theorem.

== Polynomial feature-algebra barrier

Polynomial multiplication creates new probes, but all of them lie in one
degree-bounded evaluation code. Fix integer features
$U=(u_1,...,u_m)$ on $C_r$. For $D>=0$, define
$
  cal(E)_D(U)
    =op("span")_QQ{
      (U(j)^alpha)_(j in C_r): abs(alpha)<=D
    }
    subset.eq QQ^r
$
and put $H_U(D)=dim_QQ cal(E)_D(U)$. The constant vector belongs to every
$cal(E)_D(U)$.

#theorem(name: "primitive-character full-Hilbert-rank theorem")[
  #tag("PROVED") Let $zeta$ be a primitive complex $r$-th root. If
  $F in QQ(zeta)[X_1,...,X_m]$ has total degree at most $D$ and
  $
    F(U(j))=zeta^(a j)
    quad (j in C_r, a !=0),
  $
  then
  $
    H_U(D)=r.
  $
  Consequently
  $
    binom(m+D,m)>=r,
    quad
    D>=r^(1/m)-1.
  $
  For $m=2$ this gives
  $
    D>=ceil((sqrt(8r+1)-3)/2).
  $
  A division-free fan-in-two circuit of multiplicative depth $delta$ and
  formal degree at most $2^delta$ must satisfy
  $binom(m+2^delta,m)>=r$. An explicitly expanded polynomial producing the
  character has at least $r-1$ monomials.
]

#proof[
  The scalar extension of $cal(E)_D(U)$ contains the character vector $c_a$.
  Since the evaluation space is defined over $QQ$, it contains all $r-1$
  Galois conjugates $c_(a b)$, $b in (ZZ/r ZZ)^times$. It also contains the
  constant Fourier vector $c_0$. These $r$ vectors are the full Fourier
  basis, so the evaluation space has dimension $r$. There are
  $binom(m+D,m)$ total-degree-bounded monomials, and
  $binom(m+D,m)<=(D+1)^m$, giving the degree bounds. Formal degree is at most
  $2^delta$. Finally, adjoining the constant monomial to an $s$-monomial
  support gives a unital rational span generated by at most $s+1$ vectors;
  the same Galois argument forces $s+1>=r$.
]

The conclusion is about expanded degree and support, not arithmetic gate
count. Repeated squaring and factored products can hide exponential formal
degree and exponentially many monomials in a polynomial-size circuit.

#theorem(name: "polynomial exceptional-prime obstruction")[
  #tag("PROVED") Suppose $H_U(D)<r$. There is a primitive integral
  annihilator $lambda=(lambda_0,...,lambda_(r-1))$ of
  $cal(E)_D(U)$ with
  $
    sum_j lambda_j=0,
    quad
    R_(U,D)=op("Res")(Phi_r,sum_j lambda_j X^j)!=0.
  $
  If $ell != r$ and a polynomial of total degree at most $D$ over
  $overline(FF)_ell$ evaluates on the reduced features to a primitive
  order-$r$ character, then $ell divides R_(U,D)$.
]

#proof[
  A nonzero integral annihilator exists because the rational evaluation
  space is proper. It kills the constant monomial, so its coordinate sum is
  zero and it cannot be constant. The cyclotomic minimal-polynomial argument
  makes its resultant nonzero. If the modular character belonged to the
  reduced evaluation space, applying $lambda^T$ would make
  $sum_j lambda_j bar(zeta)^(a j)=0$. Hence its polynomial and $Phi_r$ share
  a root modulo $ell$, exactly when $ell$ divides the resultant.
]

There is also an exact all-degree existence criterion. Let $cal(A)_U$ be the
pointwise rational algebra generated by the features, and let $nu(U)$ be the
number of distinct tuples
$
  (u_1(j),...,u_m(j)), quad j in C_r.
$

#theorem(name: "joint-feature injectivity criterion")[
  #tag("PROVED")
  $
    dim_QQ cal(A)_U=nu(U).
  $
  A primitive character belongs to
  $cal(A)_U$ after adjoining $zeta$ if and only if $nu(U)=r$, equivalently
  the joint feature tuple is injective on the subgroup.
]

#proof[
  Feature polynomials are constant on joint-feature fibers, giving the upper
  bound. Conversely, polynomial indicator functions on the finitely many
  distinct rational tuples realize every function on those fibers. A
  primitive character has $r$ distinct values, so it can occur only when all
  fibers are singletons; injectivity makes the algebra all of $QQ^r$.
]

Thus a uniquely encoded raw point always admits dense interpolation; the hard
question is succinct evaluation. #tag("EMPIRICAL", detail: "exact order-11
certificate") For the lifted $x/y$ features on the order-$11$ subgroup over
$FF_43$,
$
  (H_U(0),...,H_U(4))=(1,3,6,10,11).
$
The degree-three rank-ten space has a sum-zero annihilator with a nonzero
204-bit resultant divisible by $23$. The character occurs in degree three
modulo $23$, but first in degree four modulo $67$.

#tag("CITED") Finite-point polynomial evaluation codes, indicator functions,
and their affine Hilbert dimensions are standard
@lopezsoprunovvillarreal2021. Lange--Winterhof's elliptic and multivariate
discrete-log interpolation results are the closest inverse-function line
@langewinterhof2002; Serre supplies the rational cyclotomic constituent. The
repository-original claim is only the forward-character full-rank
saturation, exceptional-resultant, and SG-39 degree/sparsity synthesis.

#tag("CONJECTURE", detail: "remaining boundary") A polynomial-size factored
circuit may have the exponential expansion required above. Adaptive
exceptional-prime features, divisions, comparisons, branching, bit
extraction, carries, and unrestricted Boolean circuits remain outside A041.

== Piecewise polynomial character barrier

Polynomial branching does not recover the general $B^2$ loss inside this
forward-character model. For $S subset.eq C_r$, let
$
  cal(E)_D(U;S)
    =op("span")_QQ{
      (U(j)^alpha)_(j in S):abs(alpha)<=D
    }
    subset.eq QQ^S.
$

#theorem(name: "full restricted character-leaf rank")[
  #tag("PROVED") If $F in QQ(zeta)[X_1,...,X_m]$ has total degree at most
  $D$ and
  $
    F(U(j))=zeta^(a j)
    quad (j in S, a !=0),
  $
  then
  $
    dim_QQ cal(E)_D(U;S)=abs(S).
  $
]

#proof[
  The rational evaluation space contains the restriction of $c_a$, hence all
  $c_(a b)$ with $b in (ZZ/r ZZ)^times$. If $abs(S)<=r-1$, choose any
  $abs(S)$ nonzero frequencies. The resulting restricted Fourier matrix is a
  square minor of the prime-order Fourier matrix, so Chebotarev's theorem
  makes it invertible. The character restrictions therefore span all of
  $QQ(zeta)^S$. If $S=C_r$, the nontrivial characters have rank $r-1$ and
  the constant monomial supplies the final direction.
]

#theorem(name: "linear piecewise degree/branch tradeoff")[
  #tag("PROVED") Partition $C_r$ into $B$ nonempty branches, each using a
  total-degree-at-most-$D$ polynomial in the same $m$ rational features to
  output the primitive character. Then
  $
    B binom(m+D,m)>=r.
  $
  If $B>=2$, the numbers of explicitly stored monomials across all leaves
  sum to at least $r$; for $B=1$, at least $r-1$ are needed. A binary
  predicate tree of depth $b$ with division-free
  multiplicative-depth-$delta$ leaves obeys
  $
    2^b binom(m+2^delta,m)>=r,
    quad
    b+m delta>=log_2 r-m.
  $
]

#proof[
  The preceding theorem gives
  $abs(S_i)<=binom(m+D,m)$ on every leaf; sum the branch sizes. On every
  proper branch, the nontrivial restricted characters already have full
  rank, so its explicit monomial support has at least $abs(S_i)$ members.
  The single full-branch case is Theorem 37. Finally a depth-$b$ binary tree
  has at most $2^b$ leaves, leaf formal degree is at most $2^delta$, and
  $
    binom(m+2^delta,m)
      <=(2^delta+1)^m
      <=2^(m(delta+1)).
  $
]

For integral features the same statement holds generically and uniformly
over all partitions. Put $M=binom(m+D,m)<r$. For every
$T subset C_r$ with $abs(T)=M+1$, choose a primitive integral annihilator
$lambda_T$ of $cal(E)_D(U;T)$, extend it by zero, and put
$
  R_T=op("Res")(Phi_r,sum_j (lambda_T)_j X^j).
$
It kills the constant monomial, so $sum_j(lambda_T)_j=0$; it is nonconstant
and $R_T !=0$. Define
$
  Delta_(U,D)=product_(T subset C_r, abs(T)=M+1) R_T !=0.
$

#theorem(name: "partition-uniform modular branch barrier")[
  #tag("PROVED") If a prime $ell$ does not divide $r Delta_(U,D)$, then a
  degree-$D$ polynomial over any extension of $FF_ell$ can agree with a
  primitive character on at most $M$ subgroup elements. Hence every
  piecewise degree-$D$ evaluator, for every branch partition, satisfies
  $
    B binom(m+D,m)>=r.
  $
]

#proof[
  Agreement on $M+1$ points gives a subset $T$. Applying $lambda_T$ to the
  modular character makes its polynomial share a root with $Phi_r$, forcing
  $ell divides R_T$ and hence $ell divides Delta_(U,D)$, a contradiction.
]

#tag("EMPIRICAL", detail: "exact order-11 branch certificates") For the
lifted order-$11$ $x/y$ features, maximum character agreement in degrees
zero through three is $(1,3,6,10)$ modulo $331$, exactly the monomial
counts. Modulo the exceptional prime $23$ it is $(1,4,8,11)$. The
degree-one oversized subset ${0,1,4,5}$ has annihilator
$
  (31,-97,0,0,148,-82,0,0,0,0,0)
$
and a nonzero 74-bit resultant divisible by $23$ but not $331$.

#tag("CITED") Chebotarev/Tao nonvanishing of every prime-order complex
Fourier minor is the characteristic-zero engine @tao2005uncertainty.
Emmrich--Kunis explain why a direct modular import fails; the subset
resultants replace it. The inverse discrete-log interpolation line audited in
A023 obtains the general $B^2$ overlap scale, not the full Galois orbit of
one forward character on every leaf. The repository-original claim is only
the SG-39 full-leaf-rank, linear-$B$, and partition-uniform resultant
synthesis.

#tag("CONJECTURE", detail: "remaining boundary") The linear branch tradeoff
is not a gate-count lower bound. Polynomial-size factored leaves may have the
required exponential expansion. Exceptional primes, target-prime-dependent
features, divisions, comparisons, bit extraction, carries, and unrestricted
Boolean leaves remain outside A042.

== Galois--Schur cut and projective denominators

The previous monomial expansion is unnecessary if the circuit is cut between
target-independent preprocessing and target-oriented computation. Fix a
branch $S subset.eq C_r$ and any unital rational interface code
$
  V subset.eq QQ^S,
  quad
  w=dim_QQ V.
$
Its vectors may be arbitrary rational-valued outputs of factored arithmetic,
division, comparison, bit, carry, lookup, or Boolean preprocessing. Let
$V^((D))$ be the span of all componentwise products of $D$ vectors from $V$.
The unit pads lower degrees, and the symmetric-power map gives
$
  dim V^((D)) <= binom(w+D-1,w-1).
$

#theorem(name: "oriented Galois--Schur cut")[
  #tag("PROVED") If
  $
    c_a|_S in V^((D)) ⊗_QQ QQ(zeta),
    quad a !=0,
  $
  then
  $
    dim_QQ V^((D))=abs(S).
  $
  Hence $binom(w+D-1,w-1)>=abs(S)$. A division-free suffix of
  multiplicative depth $delta$ is covered with $D=2^delta$, regardless of
  the complexity hidden before the cut.
]

#proof[
  The Schur power is rational, so one character restriction supplies every
  nontrivial Galois-conjugate Fourier column. Chebotarev's prime Fourier-minor
  theorem makes them span the proper branch. On the full branch the unit
  supplies the missing constant direction.
]

One final quotient requires a projective invariant. Let
$
  A subset.eq QQ^S,
  quad
  p,q in A ⊗_QQ K,
  quad
  p=c_a|_S ast q,
  quad
  K=QQ(zeta),
$
with every coordinate of $q$ nonzero. Define
$
  e(q)=abs(op("Gal")(K/QQ) dot [q]),
  quad
  h(q)=(r-1)/e(q).
$
Common target-scalar rescaling does not change $e(q)$.

#theorem(name: "projective-denominator orbit bound")[
  #tag("PROVED")
  $
    dim_QQ A
      >=min(abs(S),h(q)+1)
      =min(abs(S),1+(r-1)/e(q)).
  $
  In particular, a denominator whose projective shape is rational has
  $e(q)=1$ and forces full branch rank.
]

#proof[
  Let $H$ stabilize the projective line $[q]$. For $sigma_b in H$, write
  $sigma_b(q)=alpha_b q$. Galois stability of $A ⊗ K$ then gives
  $q ast c_(a b)|_S in A ⊗ K$. Together with $q=q ast c_0$, these are
  $abs(H)+1$ distinct restricted Fourier columns multiplied by an invertible
  diagonal vector. Chebotarev gives the stated rank.
]

For $B$ leaves, common Schur capacity
$
  M=binom(w+D-1,w-1)
$
and $e(q_i)<=e$, the largest branch gives
$
  M>=min(ceil(r/B),1+(r-1)/e),
  quad
  M max(B,e)>=r-1.
$
For projectively orientation-free denominators the sharper $B M>=r$ holds.
This is a factored width--depth result, not a general gate-count lower bound.

There is a partition-uniform modular version for a fixed integral
denominator. Let an integral rational code $A subset.eq QQ^(C_r)$ have
dimension at most $M<r$ and contain a full-support integral $q$. For each
$(M+1)$-point subset $T$, choose an integral annihilator $lambda_T$ of
$A|_T$ and set
$
  L_(T,q)(X)=sum_j (lambda_T)_j q_j X^j.
$
Because $q in A$, $L_(T,q)(1)=0$. It is nonzero and cannot be a multiple of
$Phi_r$, so $R_(T,q)=op("Res")(Phi_r,L_(T,q)) !=0$.

#theorem(name: "fixed-denominator modular branch barrier")[
  #tag("PROVED") Let $Delta_(A,q)$ be the product of the $R_(T,q)$ over all
  $(M+1)$-point subsets. If
  $
    ell divides.not r Delta_(A,q)
  $
  and $q$ remains nonzero coordinatewise modulo $ell$, no quotient $p/q$
  with $p in A ⊗ overline(FF)_ell$ agrees with a primitive character on
  more than $M$ points. This is uniform over every branch partition.
]

#proof[
  Agreement on $T$ gives
  $
    0=lambda_T dot p
     =sum_j (lambda_T)_j q_j overline(zeta)^(a j)
     =L_(T,q)(overline(zeta)^a),
  $
  forcing $ell divides R_(T,q)$.
]

#tag("EMPIRICAL", detail: "exact order-11 denominator certificate") For the
degree-one code $op("span"){1,x,y}$ and $q=1+x$, maximum rational-function
character agreement is three modulo $353$ but five modulo $23$, on
${0,2,3,6,7}$. Its weighted annihilator
$
  (31,0,420,-91,0,0,-360,0,0,0,0)
$
has a nonzero 91-bit resultant divisible by $23$ but not $353$.

#tag("CITED") Componentwise products and powers of codes and their
symmetric-algebra interpretation are standard @randriambololona2015. Tao
supplies the Fourier minors. The repository-original claim is only the
arbitrary-preprocessing Galois--Schur cut, projective-denominator orbit bound,
and weighted resultant synthesis.

#tag("PROVED") The proposed linear rank--rank continuation is false. For
$v in K^S$, put
$
  rho(v)=dim_K op("span"){sigma(v):sigma in op("Gal")(K/QQ)}.
$
Every rational code containing $p,q$ has dimension at least
$max(rho(p),rho(q))$, but A044 below constructs a maximally oriented pair
whose common envelope has only square-root dimension. Target-mixed nested
divisions and unrestricted Boolean/carry computation remain outside A043.

== Mixed-radix denominator escape

Let $r$ be an odd prime, choose $2<=t<r$, and put
$N=ceil(r/t)$. Write
$
  j=t k(j)+a(j),
  quad
  0<=a(j)<t.
$
Define
$
  q_j=zeta^(-a(j)),
  quad
  p_j=zeta^(t k(j)).
$
Then every coordinate is nonzero and $p_j/q_j=zeta^j$.

#theorem(name: "exact mixed-radix envelope")[
  #tag("PROVED") The individual Galois ranks, common rational-envelope
  dimension, and projective denominator orbit are
  $
    rho(q)=t,
    quad
    rho(p)=N,
    quad
    dim_QQ A_min=t+N-1,
    quad
    e(q)=r-1.
  $
  Consequently $t=ceil(sqrt(r))$ gives a fully target-mixed pair in common
  rational dimension at most $2 ceil(sqrt(r))-1$.
]

#proof[
  The denominator uses exactly $t$ roots and the numerator exactly $N<r$.
  Every proper subset of the prime-order roots is rationally independent.
  Expand $q$ in the indicators of the remainder classes $a(j)$ and $p$ in
  the indicators of the blocks $k(j)$. Their bipartite incidence graph is
  connected: the first block meets every remainder, and every block meets
  remainder zero. Its vertex-indicator rank is therefore the number of
  vertices minus one. For the projective orbit, coordinate zero fixes the
  common scalar and coordinate one forces the Galois multiplier to be one.
]

More generally, suppose on $s$ points that
$
  q_j=zeta^(u_j),
  quad
  p_j=zeta^(v_j),
  quad
  v_j-u_j equiv a j mod r,
  quad a !=0,
$
and both exponent sets are proper. The pairs $(u_j,v_j)$ are distinct edges
of a simple bipartite graph. Its vertex-indicator span is exactly the common
rational envelope.

#theorem(name: "monomial-denominator envelope bound")[
  #tag("PROVED") If that common envelope has dimension $M$, then
  $
    s<=floor((M+1)^2/4),
    quad
    M>=ceil(2 sqrt(s)-1).
  $
  Also
  $s<=rho(q) rho(p)$, so
  $max(rho(q),rho(p))>=ceil(sqrt(s))$.
]

#proof[
  In a connected component with side sizes $u_i,v_i$, put
  $M_i=u_i+v_i-1$. Simplicity bounds its edges by
  $u_i v_i<=floor((M_i+1)^2/4)$. The integer function
  $F(m)=floor((m+1)^2/4)$ is superadditive, so summing over components gives
  the claim. The individual product bound follows because the edge map is
  injective.
]

#tag("EMPIRICAL", detail: "exact order-11 mixed denominator") For
$r=11,t=3$, the ranks are $(rho(q),rho(p),dim A_min)=(3,4,6)$, the
projective denominator orbit has size ten, and the monomial lower bound is
also six.

#tag("CITED") Difference bases in cyclic groups have a classical
square-root theory @banakhgavrylkiv2019. The mixed-radix/difference-cover
device is not new. The repository-original synthesis is its exact
target-mixed cyclotomic denominator-code translation and the matching
monomial-envelope theorem.

#tag("CONJECTURE", detail: "computational boundary") The construction is not
a source evaluator: it explicitly uses $j mod t$ and $floor(j/t)$. A
resolution now has to charge computation of those labels from the encoded
point, handle arbitrary algebraic denominators, or replace them by a
genuinely coordinate-computable construction.

== Binary character factorization and source completeness

Let $m_0,...,m_(k-1)>=2$ be radices smaller than $r$, put
$
  R_0=1,
  quad
  R_i=product_(h<i) m_h,
  quad
  product_i m_i>=r,
$
and write the unique expansion
$
  j=sum_(i=0)^(k-1) R_i a_i(j),
  quad
  0<=a_i(j)<m_i.
$
Define the target-oriented digit factors
$
  f_i(j)=zeta^(R_i a_i(j)).
$
They satisfy $product_i f_i(j)=zeta^j$. If
$
  d_i=min(m_i,ceil(r/R_i))
$
is the number of digit values occurring on $0<=j<r$, let $A_min$ be the
smallest rational evaluation code containing every $f_i$ after scalar
extension to $K=QQ(zeta)$.

#theorem(name: "exact multidigit envelope")[
  #tag("PROVED") The individual ranks and exact common rational-envelope
  dimension are
  $
    rho(f_i)=d_i,
    quad
    dim_QQ A_min=1+sum_(i=0)^(k-1)(d_i-1).
  $
  Every nonconstant $f_i$ has maximal projective cyclotomic orbit $r-1$.
]

#proof[
  Let $D_(i,a)$ be the indicator of the digit class $a_i(j)=a$. Then
  $
    f_i=sum_(a=0)^(d_i-1) zeta^(R_i a) D_(i,a).
  $
  These roots form a proper subset of the prime-order roots and are
  rationally independent, so the coefficient code of $f_i$ is exactly its
  digit-indicator span. All digit partitions sum to the all-ones vector,
  giving the stated upper bound. For equality, the vectors
  $
    bold(1),
    quad
    D_(i,a) space (1<=a<d_i)
  $
  are independent: coordinate zero isolates the first coefficient, and
  coordinate $j=a R_i<r$ then isolates $D_(i,a)$. Finally, a projective
  stabilizer fixes its scalar at coordinate zero and its Galois multiplier
  at coordinate $R_i$.
]

Take $n=ceil(log_2 r)$ and use $n$ binary radices. Every digit occurs, so
$
  rho(f_i)=2,
  quad
  dim_QQ A_min=n+1,
  quad
  product_(i=0)^(n-1) f_i(j)=zeta^j.
$
A balanced product has target multiplication depth $ceil(log_2 n)$. Thus
individual Galois rank, common rational-envelope dimension, factor count,
and target multiplication depth are all logarithmic or polylogarithmic; the
factors are maximally oriented, making A043's small-orbit bound vacuous.

#theorem(name: "exposed binary-factor completeness")[
  #tag("PROVED") For a concrete source $C=op("span")(P)$, evaluating all
  binary factors
  $
    f_i(j P)=zeta^(2^i a_i(j))
  $
  is deterministically polynomial-time equivalent to recovering $j$ from
  $j P$.
]

#proof[
  A discrete logarithm gives all bits and therefore all factors. Conversely,
  each returned factor belongs to the public two-element set
  ${1,zeta^(2^i)}$. Equality with those values reveals $a_i(j)$, and
  $j=sum_i 2^i a_i(j)$. This uses $O(log r)$ target comparisons. The same
  reduction applies when the factors are named intermediate registers of a
  larger evaluator.
]

#tag("EMPIRICAL", detail: "exact order-101 binary factorization") For
$r=101$, seven rank-two factors multiply to the primitive character and
have exact common rational-envelope dimension eight.

#tag("CITED") Mixed-radix number systems are classical @debruijn1956, and
the generic-source corollary follows from Shoup @shoup. The
repository-original synthesis is the exact cyclotomic coefficient-code
formula and exposed-factor source completeness, not the digit decomposition.

== Public-exponent factor decoder

Let $U_i subset.eq FF_r$ be public exponent alphabets, let
$epsilon_i in {-1,1}$, $a !=0$, and suppose arbitrary coordinate-aware
subroutines expose
$
  g_i(j P) in {zeta^u:u in U_i},
  quad
  product_i g_i(j P)^(epsilon_i)=zeta^(a j+b).
$
Put $A=sum_i abs(U_i)$.

#theorem(name: "public-exponent factor decoder")[
  #tag("PROVED") The factors determine the source logarithm using $O(A)$
  target exponentiations and equality tests. If
  $g_i(j P)=zeta^(u_i)$, then
  $
    j=a^(-1)(sum_i epsilon_i u_i-b) mod r.
  $
  Hence every exposed polynomial-total-size public cyclotomic factorization
  is ECDLP-complete, independently of the source representation and the
  coordinate, branching, denominator, or Boolean implementation of its
  factor subroutines.
]

#proof[
  Build each public table ${ (zeta^u,u):u in U_i }$. Exact order $r$ makes
  its values distinct, so equality identifies every selected $u_i$. The
  signed product identity gives
  $sum_i epsilon_i u_i=a j+b mod r$, and inversion of $a$ gives the formula.
]

For A044, $A=t+ceil(r/t)$, so the balanced decoder has square-root table
size. For A045, $A=2 ceil(log_2 r)$, so the decoder is polynomial. The exact
certificates recover all order-$11$ A044 scalars from total alphabet size
seven and all order-$101$ A045 scalars from total size fourteen.

#tag("CITED") Shoup supplies the generic-query corollary @shoup.
Koblitz--Menezes give the generic/concrete warning @koblitzmenezes2007, while
Verheul and Moody are conceptual hard-problem-consequence predecessors
@verheul2001 @moody2008. The public-exponent decoder for arbitrary
coordinate-aware factor subroutines is the repository synthesis.

#tag("CONJECTURE", detail: "remaining computational boundary") A046 does not
exclude a superpolynomial or unlabelled exponent alphabet, factors outside a
public cyclotomic torsor, or a direct circuit that exposes only the final
character. Arbitrary algebraic or nested divisions and unrestricted
coordinate Boolean/carry code remain open there.

== Calibration-span decoder

Let $C=angle(P)$ have prime order $r$, let
$mu=angle(h) subset F^times$ have exact order $r$, and suppose arbitrary
coordinate-aware subroutines expose finite factor images
$
  V_i=g_i(C) subset.eq gamma_i mu,
  quad
  product_i g_i(j P)^(epsilon_i)=h^j,
$
where $epsilon_i in {-1,1}$. Neither $V_i$, its exponent labels, nor
$gamma_i$ is supplied. Put $A=sum_i abs(V_i)$.

For each factor/value pair $(i,v)$ use one formal coordinate. Define $z(j)$
to have a leading $1$ and, in the $(i,v)$ coordinate, the signed indicator
$epsilon_i$ when $g_i(j P)=v$ and $0$ otherwise.

#lemma(name: "hidden factor functional")[
  #tag("PROVED") There is an unknown
  $theta in FF_r^(A+1)$ satisfying $z(j) dot theta=j$ for every
  $j in FF_r$.
]

#proof[
  Write every $v in V_i$ as $v=gamma_i h^(u_(i,v))$. At $j=0$, the product
  identity shows that $product_i gamma_i^(epsilon_i)=h^c$ for some $c$.
  Comparing exponents in the identity gives
  $
    c+sum_i epsilon_i u_(i,g_i(j P))=j mod r.
  $
  Taking $theta$ to be $c$ followed by all $u_(i,v)$ proves the claim. The
  decoder below never computes this vector.
]

#theorem(name: "unlabelled factor calibration")[
  #tag("PROVED") Choose $m$ independent uniform known scalars $T_s$, evaluate
  the factor tuple at $T_s P$, and retain their incidence rows. For an
  independent uniform challenge $J$, solve
  $
    z(J)=sum_s lambda_s z(T_s).
  $
  When consistent, output $sum_s lambda_s T_s$. This equals $J$, and the
  success probability is at least
  $
    1-(A+1)/(m+1).
  $
  Consequently, if $A=(log r)^(O(1))$, joint factor evaluation gives a
  randomized polynomial-time ECDLP algorithm on $C$.
]

#proof[
  The iid incidence rows lie in a space of dimension at most $A+1$.
  Shamir's distribution-free span lemma bounds the probability that the
  last of $m+1$ iid vectors is outside the span of its predecessors by
  $(A+1)/(m+1)$ @shamir2018. On the span event, applying the hidden
  functional gives
  $
    J=z(J) dot theta
     =sum_s lambda_s z(T_s) dot theta
     =sum_s lambda_s T_s.
  $
  Only equality of explicit factor values and linear algebra over $FF_r$ are
  used. For an arbitrary challenge $Q=j P$, replace it by
  $Q+S P=(j+S)P$ for uniform known $S$, decode the uniform logarithm, and
  subtract $S$. Taking $m=4(A+1)$ gives constant success, and repetition
  amplifies it.
]

#tag("EMPIRICAL", detail: "order-101 incidence calibration") For A045's
seven binary factors, $A=14$. The eight known scalars
${0,1,2,4,8,16,32,64}$ span every challenge row and decode all $101$
logarithms. With $m=30$, all $1000$ seeded random trials succeeded; the
distribution-free theorem gives the conservative failure bound $15/31$.

#tag("CITED") Shamir supplies the span-sampling lemma, whose rank-increment
proof works over any field @shamir2018. The hidden factor-incidence
functional, calibration on known elliptic-curve multiples, and DLP
consequence are the repository-original synthesis. No publication-level
priority claim is made.

#tag("CONJECTURE", detail: "remaining computational boundary") A047 does not
cover a superpolynomial total alphabet, a factor image meeting several
$mu$-cosets, a final-only circuit with no exposed factors, or general
additive/algebraic intermediates without a signed multiplicative
factorization. A048 removes the several-coset case when $mu$ is a direct
summand, and A049 removes it without that hypothesis.

== Finite-module factor decoder

Let $T$ be an explicit finite abelian target, let public $N$ annihilate
$T$, and let $h in T$ have exact prime order $r$, with $r$ dividing $N$.
Suppose arbitrary coordinate-aware subroutines expose finite images
$V_i=g_i(C)$ with public signs $epsilon_i$ and
$
  product_i g_i(j P)^(epsilon_i)=h^(a j+b),
  quad a !=0.
$
Put $A=sum_i abs(V_i)$ and $R=ZZ/N ZZ$. Give a leading constant and every
factor/value pair one formal coordinate, and let $z(j) in R^(A+1)$ be the
corresponding signed one-hot row.

#lemma(name: "distribution-free finite-module span")[
  #tag("PROVED") If $X_1,...,X_(m+1)$ are iid elements of a finite
  $R$-module $M$, then
  $
    Pr[X_(m+1) in.not angle(X_1,...,X_m)_R]
    <= log_2 abs(M)/(m+1).
  $
  For $M subset.eq R^n$, this is at most
  $n ceil(log_2 N)/(m+1)$.
]

#proof[
  Let $M_s$ be the submodule generated by the first $s$ samples and let
  $I_s$ indicate a strict inclusion $M_(s-1) subset M_s$. Every strict
  inclusion at least doubles module size, so every sample sequence has at
  most $log_2 abs(M)$ increments. If $nu$ is the common distribution, then
  $Pr[I_s=1]=EE[1-nu(M_(s-1))]$. These probabilities are nonincreasing
  because the modules only grow. Therefore the last probability is at most
  their average, proving the claim.
]

#theorem(name: "arbitrary finite-abelian factor calibration")[
  #tag("PROVED") Evaluate the factor tuple at $m$ independent uniform known
  multiples $T_s P$. For an independent uniform challenge $J$, solve
  $
    z(J)=sum_s lambda_s z(T_s)
    quad (lambda_s in R).
  $
  On consistency, output
  $
    a^(-1)(
      sum_s (lambda_s mod r)(a T_s+b)-b
    ) mod r.
  $
  This equals $J$, and failure is at most
  $
    ((A+1) ceil(log_2 N))/(m+1).
  $
  Given a polynomial upper bound on $A$ and polynomial $log N$, joint factor
  evaluation gives randomized polynomial-time ECDLP.
]

#proof[
  Map the constant formal basis vector to the identity of $T$ and the
  $(i,v)$ basis vector to $v$. Since $N$ annihilates $T$, this defines an
  $R$-module homomorphism $Phi:R^(A+1)->T$ with
  $Phi(z(j))=h^(a j+b)$. A row relation has
  $sum_s lambda_s=1 mod N$ in its constant coordinate. Applying $Phi$ gives
  $
    h^(a J+b)=h^(sum_s lambda_s(a T_s+b)).
  $
  Exact order $r$ proves the output formula. The module-span lemma gives the
  probability bound. Take
  $m=4(A+1)ceil(log_2 N)$, randomize an arbitrary challenge by adding a
  known uniform multiple of $P$, and repeat. Linear congruence systems over
  composite $N$ are solvable in polynomial bit complexity through integer
  Smith or Hermite normal form @kannanbachem1979.
]

A048 is the elementary intermediate case: in a cyclic ambient group of
order $r s$ with $gcd(r,s)=1$, the public map
$x |-> x^(s(s^(-1) mod r))$ retracts onto the order-$r$ subgroup. Standard
cofactor clearing is prior art @rfc9380. A049 needs neither this projection
nor a cyclic target and also permits $r^2$ to divide $N$.

#tag("EMPIRICAL", detail: "raw order-11 multi-coset module calibration") In
$FF_23^times$, a five-factor signed tuple of total raw alphabet ten has its
first factor meet both order-$11$ subgroup cosets. Without projecting or
labelling any value, calibration over $ZZ/22 ZZ$ at
${0,1,2,4,8}$ decodes all eleven source logarithms.

#tag("CITED") Shamir supplies the vector-space sampling predecessor
@shamir2018. Kannan--Bachem supply polynomial Smith/Hermite normal-form
algorithms @kannanbachem1979, and RFC 9380 records standard cofactor clearing
@rfc9380. The finite-module chain lemma, formal factor homomorphism, and DLP
calibration consequence are the repository-original synthesis. No
publication-level priority claim is made.

#tag("CONJECTURE", detail: "remaining computational boundary") A049 closes
every exposed signed factorization with polynomial total finite alphabet and
polynomial target encoding length. It does not close a superpolynomial
alphabet, a final-only circuit whose output itself has $r$ values, or
nonseparable additive/algebraic/Boolean intermediates with no exposed
polynomial-alphabet signed-product interface.

= Conclusion

The problem asked for a classification of curves admitting a polynomial-time
injective homomorphism into an easy-DLP group, together with an explicit decision
about Weil descent, validated demonstrations of both known transfers, a common
structural description, a candidate table, and a restricted classification. We
delivered all of these in their honest form. The two elementary transfers are one
character construction (#ref(<tab:frame>)); Weil descent counts as a known third
geometric family; and the candidate table (#ref(<fig:tax>)) has a proof, a
citation, or an explicit construction behind every verdict. The structural core is a
chain of exclusions — algebraic-group rigidity, generic-source impossibility,
rational degree/branch/depth bounds, and proper/mixed rigidity — that together
rule out every generic and rational construction and force any nontrivial global
image back onto the elliptic side. The empirical layer validates both elementary
transfers, the ring-class composition, the maximal Kummer character, and each
negative probe at toy scale.

A025 is a complete control theorem. On the Linnik-succinct trace-zero family,
the conductor quotient turns every pairing value into a canonical reduced form
of discriminant $-4p^2$, injectively on the source subgroup, and Gaussian ideal
extension reduces its target logarithm to the accepted finite-field DLP. The
construction also settles its own classification: it factors through the known
pairing and efficiently returns to the same torus, so it is an ordinary
ring-class presentation rather than a new attack mechanism.

A028 supplies the genuinely broader conclusion. Every prime-order subgroup of
an explicit imaginary-quadratic Picard target has an injective post-character
in a conductor residue group or a maximal Kummer power-residue group. The
proof is independent of the source evaluator and therefore includes direct
form synthesis, external conductor support, and unrelated maximal quadratic
fields. Algebraic separation and compact evaluation are unconditional; the
uniform short separator uses the standing ERH/GRH convention. The ordinary
class presentation is never an independent fourth endpoint.

The target-only problem is now closed independently and unconditionally.
For every odd prime $r$, the wild conductor element $1+r i$ in the order
$ZZ+r^2ZZ[i]$ contracts and reduces to $[r^2,2r,r^2+1]$, an exact-order-$r$
class with only $Theta(log r)$ discriminant bits and an exposed additive
target logarithm. The hidden obstruction in the earlier search was an
unnecessary maximal-order requirement. Its source evaluator is not a free
next step: the unique wild line makes that evaluator polynomial-time
equivalent to ECDLP.

The final matrix theorem goes beyond every rational evaluator model in the
paper. For any arbitrary evaluator into a polynomial-dimensional affine
target in source characteristic, one order-$r$ image matrix forces either the
anomalous case or polynomial embedding degree. Together with A028 this leaves
one precise ordinary-class residual: a cross-characteristic multiplicative
representation converter. Constructing it would be a genuinely new transfer;
excluding every coordinate implementation would be a genuine computational
lower bound.

The lift-barrier theorem removes the most natural algebraic implementation of
that converter. Same-prime canonical lifting is unique but only re-encodes the
source; a useful second-prime section is the converter itself; and a dense
canonical/Deuring or rational global torsion bridge has exponential field
degree. The residue-rebasing theorem removes the closest finite-field
implementation as well: neither a Ward-recurrence EDS nor the least positive
representatives of an actual prime-field character can become the missing
character in a second prime. The cyclotomic-torsor theorem then removes every
common-base natural finite/local character construction: there is no integral
section, and a dense finite parameter algebra has rank at least $r-1$. Small
local splitting degrees only restate the exponent-preserving transport. The
Frobenius-orientation theorem finally applies to arbitrary
presentation-covariant bit programs: their public orientation data must have
orbit divisible by $op("ord")_r(ell)$, and symmetric norm-style
postprocessing is trivial on the $r$-torsion. The Gauss-period theorem shows
that trace compression only trades local degree $f$ for global degree
$(r-1)/f$; their product is $r-1$. Keeping the orientation public does not
make a single translated feature succinct: full source spectrum forces all
$r$ target-field probes, and one nonzero base-field coordinate costs at
least $ceil((r-f)/f)+1$ probes, even with full target-field coefficients.
More generally, $t$ taps from a feature with $z$ spectral zeros to target
support $h$ obey $t(z+h)>=r$. A nonconstant integer-lifted feature has holes
only at prime divisors of its explicit cyclotomic resultant. Even arbitrary
linear cancellation among a fixed finite probe dictionary cannot use fewer
than $r-1$ rational dimensions, and after modular reduction it can escape
only at prime divisors of another explicit nonzero resultant product.
Polynomial multiplication does not remove the generic obstruction: one
primitive character forces the degree-bounded unital evaluation code to have
full rank $r$, so $binom(m+D,m)>=r$ and an explicit expansion has at least
$r-1$ monomials. A lower-rank degree again works only at an explicit
resultant prime. Branching does not restore the quadratic loss in this model:
every character leaf has full restricted rank, so
$B binom(m+D,m)>=r$; one subset-resultant product makes this uniform over
all partitions at generic target characteristics. Cutting after arbitrary
rational preprocessing gives a representation-independent refinement: a
width-$w$ interface followed by target-oriented Schur degree $D$ has
dimension at most $binom(w+D-1,w-1)$, regardless of how the interface was
computed. For one final quotient $p/q=c_a$, a denominator with projective
cyclotomic orbit $e$ forces leaf dimension at least
$min(abs(S),1+(r-1)/e)$. Thus a uniform $B$-leaf model satisfies
$M max(B,e)>=r-1$, and an orientation-free denominator gives $B M>=r$.
A weighted subset-resultant makes the fixed integral-denominator statement
partition-uniform outside an explicit finite set of characteristics. These
requirements are
sharp at their stated scopes: the exact order-$11$ fixture escapes both
linearly, nonlinearly, and on oversized branches in exceptional
characteristic $23$; the same fixture shows that a fixed denominator can
raise agreement from three to five points there, exactly when its weighted
resultant vanishes. What survives must use a denominator whose projective
orientation varies with the target. A044 shows exactly why this matters:
mixed-radix pure-root numerator and denominator vectors realize the full
character in common rational dimension $O(sqrt(r))$, and the matching
monomial lower bound proves that this scale is sharp. But the construction
reads $j mod t$ and $floor(j/t)$, so it is not a source evaluator. A045
iterates the construction to binary digits: the full character is a product
of $ceil(log_2 r)$ rank-two factors in exact common dimension
$1+ceil(log_2 r)$. This rules out final rank and factor depth as universal
obstructions. At the same time, every exposed factor reveals one bit of $j$,
so evaluating the tuple is polynomial-time equivalent to ECDLP. A046 removes
the digit-specific inverse: every exposed public cyclotomic factor tuple of
polynomial total alphabet size yields $j$ by exponent-table lookup and signed
addition, regardless of how its factor subroutines use source coordinates.
A047 removes the public alphabets, exponent labels, and coset representatives:
known source multiples calibrate the hidden scalar functional on one-hot
factor-incidence rows, with failure at most $(A+1)/(m+1)$. Thus every exposed
polynomial-total-alphabet tuple whose factor images lie in individual
cyclotomic cosets is ECDLP-complete. A049 goes further: over
$ZZ/N ZZ$, the formal factor map itself is a module homomorphism, so every
exposed polynomial-total-alphabet signed factorization into a polynomial-bit
finite abelian target is ECDLP-complete, with no coset, cyclicity,
direct-summand, or repeated-$r$ hypothesis. What survives is therefore a
superpolynomial alphabet, a direct circuit with no exposed factor registers,
an arbitrary nonseparable algebraic or nested target-dependent division, an
exceptional-prime adaptive interface, or unrestricted Boolean/bit/carry
operations tied to the selected encodings. No general gate-count lower bound
is claimed here. The unrestricted
classification therefore remains open exactly at that bit-complexity
boundary and for unrelated proper or non-algebraic targets.

#v(1em)
#line(length: 100%, stroke: 0.6pt + rule-col)
#v(0.5em)

#heading(numbering: none, level: 1)[Reproducibility]

#text(size: 9.3pt)[
All computations use toy parameters under the repository's 60-bit ceiling. The
two elementary transfer demonstrations and their timing matrices are produced by
`run_transfers.py` (raw and scaling CSVs dated `20260722`); the CM/annihilator,
ray-class and principal-unit probes by `probe_cm_class_targets.py`; the Buell
residue-coordinate experiment by `probe_buell_reduction.py`; the exact-order
census by `probe_exact_order_targets.py`; the pairing-to-ring-class validation
by `probe_ring_class_transfer.py`; the maximal Kummer-character checks by
`probe_kummer_class_character.py`; and the finite piecewise-overlap
falsification certificate by `audit_rational_tradeoffs.py`. The all-conductor,
wild-layer, and intrinsic trace-two checks are produced by
`probe_conductor_universality.py`. The uniform prescribed-order theorem and
its closed reduction certificate are checked by
`construct_sg30_ring_class_target.py`, with a permanent 15-prime CSV. The
same-characteristic matrix theorem is checked on exact semisimple and
conjugated-unipotent fixtures by `probe_affine_endpoint_collapse.py`. The
finite section count and simply transitive shear action in the lift barrier
are checked by `probe_lift_section_ambiguity.py`. The subgroup-sum,
multiplicative-defect, and Ward-recurrence certificates are checked by
`probe_residue_rebasing.py`. The cyclotomic torsor action, global/local
degrees, and oriented transport are checked by
`probe_character_torsor.py`. Frobenius orbit size, public-orientation
divisibility, and norm collapse are checked by
`probe_frobenius_orientation.py`. Frobenius subgroups, exponent cosets, and
the exact Gauss-period degree product are checked by
`probe_gauss_period_product.py`. Frobenius frequency orbits, cyclic gaps,
the dense identity-indicator filter, and natural coordinate spectra for the
translation-filter bounds are checked by `probe_translation_filter.py`.
Defect/tap bounds, circulant resultants, and the sharp two-tap sparse-spectrum
fixture are checked by `probe_spectral_defect.py`. Rational ranks,
cofactor annihilators, exceptional resultants, and the exact eight-probe
modular span are checked by `probe_multifeature_galois_span.py`. Monomial
counts, affine Hilbert ranks, joint injectivity, degree obstructions, and the
exceptional degree-three drop are checked by
`probe_polynomial_feature_algebra.py`. Piecewise monomial capacity, exact
maximum-agreement profiles, and oversized-subset resultants are checked by
`probe_piecewise_polynomial_character.py`. Schur capacities,
projective-denominator orbit bounds, fixed-denominator agreement profiles,
and weighted resultants are checked by
`probe_galois_schur_denominator.py`. Mixed-radix coefficient ranks,
projective orbits, and bipartite monomial-envelope bounds are checked by
`probe_mixed_denominator_grid.py`. Multidigit factor products, individual
and common coefficient ranks, and binary scalar reconstruction are checked
by `probe_multidigit_character_factorization.py`. Public exponent-table
decoding for the A044 and A045 factor tuples is checked by
`probe_public_exponent_factor_decoder.py`. Unlabelled factor-incidence
calibration, the deterministic order-$101$ spanning set, and random
calibration trials are checked by `probe_calibration_span_decoder.py`. The
direct-summand projector and its two-coset fixture are checked by
`probe_direct_summand_factor_projection.py`. Raw multi-coset calibration over
$ZZ/22 ZZ$ is checked by `probe_finite_module_factor_decoder.py`. Each
writes a seeded CSV named in
the captions and figures above. The four figures are regenerated
by `figures/P1.5/make.py` directly from those CSVs. Every mathematical claim
carries one of the epistemic tags #tag("PROVED"), #tag("CITED"),
#tag("EMPIRICAL", detail: "range"), #tag("CONDITIONAL", detail: "hypothesis"),
or #tag("CONJECTURE") exactly as used in the research log; untagged sentences are
exposition, not claims. In particular the toy multiplicative targets are solved
by BSGS, so they validate the map and answer but not the finite-field
subexponential asymptotic, and the literature and census results are bounded
searches, not nonexistence or uniformity theorems.
]

#bibliography("refs/P1.5.bib", title: [References], style: "ieee")
