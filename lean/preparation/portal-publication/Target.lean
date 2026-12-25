import Mathlib.Init

def zhouIsPrime (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

def zhouPredecessor (p q : Nat) : Prop :=
  zhouIsPrime q ∧ q < p ∧ ∃ a b : Nat, p - q = 2 ^ a * 3 ^ b

def wishpool_target_prop : Prop :=
  ∀ p : Nat, zhouIsPrime p → 3 ≤ p → ∃ q : Nat, zhouPredecessor p q
