import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace Frontiers

theorem shortGaps (x c : ℕ → ℕ) (H : ℕ)
    (hc : ∀ i, c i ≤ c (i+1)) (h0 : x 0 < c 0 + H)
    (hs : ∀ i, x (i+1) < c (i+1) + H ∨ x (i+1) < x i + H) (i : ℕ) :
    x i < c i + (i+1)*H := by
  induction i with
  | zero => simpa using h0
  | succ i ih =>
    have step := hc i
    have eq : (i+1+1)*H=(i+1)*H+H := by ring
    rw [eq]
    rcases hs i with h | h <;> omega

theorem longGap (x c : ℕ → ℕ) (H : ℕ)
    (hc : ∀ i, c i ≤ c (i+1)) (i : ℕ) (hi : c i + (i+1)*H ≤ x i) :
    c 0+H ≤ x 0 ∨ ∃ t, c (t+1)+H ≤ x (t+1) ∧ x t+H ≤ x (t+1) := by
  by_contra hf
  have h0 : x 0 < c 0+H := Nat.lt_of_not_ge (fun h => hf (Or.inl h))
  have hs : ∀ t, x (t+1)<c (t+1)+H ∨ x (t+1)<x t+H := by
    intro t
    by_cases h : c (t+1)+H ≤ x (t+1)
    · exact Or.inr (Nat.lt_of_not_ge (fun g => hf (Or.inr ⟨t,h,g⟩)))
    · exact Or.inl (Nat.lt_of_not_ge h)
  exact (Nat.not_lt_of_ge hi) (shortGaps x c H hc h0 hs i)

theorem exponent (l g : ℝ) :
    (1-g)+(l-1)=l-g := by ring

theorem directions (r j b : ℝ) : r-(r-j-b)-b=j := by ring

theorem extremeWeight (a j s w z : ℝ) :
    (s+j*w)-j*a+z=s+j*(w-a)+z := by ring

theorem roundingCost (c k E A B : ℝ)
    (h1 : A ≤ -c*k*E) (h2 : -(c*k*E/2+B) ≤ A) : c*k*E ≤ 2*B := by
  linarith only [h1,h2]

theorem signedError (u v h t : ℝ) :
    (u-v)+(h-t)=u+h-(v+t) := by ring

theorem middleGain (E F h t c D P Q G : ℝ)
    (hu : E ≤ F-(c+D)*h+P+c*t+Q)
    (hl : F-D*h+P+Q+G ≤ E-c*(t-h)) : G ≤ 0 := by
  linarith only [hu,hl]

theorem gapPositive (x h t : ℝ) (hp : 0 < x) (ht : 0 < h+t) :
    0 < x*(h+t) := mul_pos hp ht

theorem singleMargin (j i a : ℝ) (hi : 0 ≤ i) (ha : a ≤ 1) (hm : j*(1-a)<1) :
    2*(j-i-1)<(2*j-i)*a := by
  linarith only [hm,hi,mul_nonneg hi (sub_nonneg.mpr ha)]

theorem multipleMargin (j i a : ℝ) (h : (2*j+1-i)*(1-a)<2) :
    (j-1+j-i)+a < (2*j+2-i)*a := by linarith only [h]

theorem oneExterior (j i a : ℝ) (h : (j-i+2)*(1-a)<1) :
    (j-1)*a+(1-a)+(j-i)+2*a < (2*j+2-i)*a := by
  linarith only [h]

theorem supportedMargin (j i b : ℝ) :
    j-1+(j-i)+2*b<2*j+2*b-i := by linarith

theorem edit (j b k t H Y : ℝ)
    (h : H+Y ≤ (2*j+2*b-1)*k*t) :
    k*t ≤ 2*(j+b)*k*t-H-Y := by linarith only [h]

theorem rankGap (j r a : ℝ) (h : j+2 ≤ r) (ha : a ≤ 1) (hr : r*(1-a)<1) :
    (j+2)*(1-a)<1 := by
  linarith only [hr,mul_le_mul_of_nonneg_right h (sub_nonneg.mpr ha)]

theorem blockClip (a b k : ℕ) (ha : a ≤ b) : min a k ≤ min b k := by omega

theorem fixedLetter (x i j : ℕ) (h : i ≤ j) :
    x+i ≤ x+j := Nat.add_le_add_left h x

end Frontiers

#print axioms Frontiers.shortGaps
#print axioms Frontiers.longGap
#print axioms Frontiers.exponent
#print axioms Frontiers.directions
#print axioms Frontiers.extremeWeight
#print axioms Frontiers.roundingCost
#print axioms Frontiers.signedError
#print axioms Frontiers.middleGain
#print axioms Frontiers.gapPositive
#print axioms Frontiers.singleMargin
#print axioms Frontiers.multipleMargin
#print axioms Frontiers.oneExterior
#print axioms Frontiers.supportedMargin
#print axioms Frontiers.edit
#print axioms Frontiers.rankGap
#print axioms Frontiers.blockClip
#print axioms Frontiers.fixedLetter
