# Shamir 2018 - distribution-free span sampling

- [CITED] Ohad Shamir, "Distribution-Specific Hardness of Learning Neural
  Networks," *Journal of Machine Learning Research* 19 (2018), 1--29.
- [CITED] Lemma 13 proves the distribution-free span-sampling estimate used
  in A047: if \(X_1,\ldots,X_{m+1}\) are iid vectors in dimension \(d\),
  then
  \[
    \Pr\!\left[
      X_{m+1}\notin\operatorname{span}(X_1,\ldots,X_m)
    \right]
    \le \frac{d}{m+1}.
  \]
  The proof counts at most \(d\) strict rank increases and uses monotonicity
  of the missing-span probability. It is field-independent.
- [PROVED] A047's application to unlabelled cyclotomic-coset factor
  incidence rows, calibration on known elliptic-curve multiples, and ECDLP
  decoder is repository work; it is not attributed to Shamir.
- Primary source:
  <https://jmlr.org/papers/v19/17-537.html>.
