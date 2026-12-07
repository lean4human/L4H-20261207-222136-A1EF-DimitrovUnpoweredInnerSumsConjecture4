import Mathlib

def wishpool_target_prop : Prop := (
∀ n : ℕ, 2 ≤ n → ∀ k : ℕ, 1 ≤ k →
  let psi : ℕ := n / n.primeFactors.prod (fun p => p) * n.primeFactors.prod (fun p => p + 1)
  let a : ℝ := Nat.totient n
  let b : ℝ := psi
  let c : ℝ := ArithmeticFunction.sigma 1 n
  let N : ℝ := n
  let x : ℝ := a ^ k * (b + c)
  let y : ℝ := b ^ k * (a + c)
  let z : ℝ := c ^ k * (a + b)
  (x + y + z) * (1 / x + 1 / y + 1 / z) ≥
    (5 * N * (N + 1) ^ (k - 1) * (N - 1) ^ k + 2 * (N - 1) ^ (2 * k) + 2 * N ^ 2 * (N + 1) ^ (2 * k - 2)) / (N * (N + 1) ^ (k - 1) * (N - 1) ^ k)
)
