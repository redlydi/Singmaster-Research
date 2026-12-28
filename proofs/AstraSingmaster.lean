/-
A proof from the moving gcd estimate and the polynomial endpoint estimate.
Uses Rahil Banthia's pascal-multiplicity, revision
39b1fd97d862cc82f58e7c2568b42fbdd6efb40c (Apache-2.0).
Adapted parts of Runs/PowerPair.lean, Runs/PascalScale.lean and
Runs/PascalJump.lean, copyright 2026 Rahil Banthia. Changes include
a direct 3/4 gcd estimate, the split by the weight of the last block,
and the proof for closed index ranges. See the accompanying source notice.
-/
module

public import Runs.TransportEstimate
public import Runs.PowerLow
public import Runs.PascalIdentity
public import Runs.PascalCount

@[expose] public section
noncomputable section

namespace Astra

open Consecutive Consecutive.Ratio Consecutive.Power Consecutive.Final
open Real Filter

variable {a b c d s x y k l H A B : ℕ}

/-- Factorials and the exceptional positions account for at most
two length losses and half of the later weight (up to rounding). -/
theorem affine_budget (hk : 0 < k) (hl : 8 ≤ l) (hxy : x + k ≤ y)
    (hkH : k ≤ H) (hlH : l ≤ H) (hB : 0 < B) (hH : A+B+1 ≤ H) :
    log (Nat.gcd (P x k) (P y l)) ≤
      2 * (H * log H) + 9/16 * weight y l +
      (↑(A+B+1 : ℕ) : ℝ) * H * (log (apart (A*x) (B*y)) + 2 * log H) := by
  have div := (gcd_dvd_pay_factorials x k y l).trans (mul_dvd_mul_left _
    (gcd_choose_dvd_exceptions_offset hB hk (by omega) hxy A))
  have fk := Nat.factorial_pos k
  have fl := Nat.factorial_pos l
  have he := exceptions_pos A B y l
  have ho := offsetProduct_pos A B x k y l
  have budget := log_mono_nat (Nat.le_of_dvd
    (Nat.mul_pos (Nat.mul_pos fk fl) (Nat.mul_pos he ho)) div)
  rw [log_nat_mul (Nat.mul_pos fk fl) (Nat.mul_pos he ho), log_nat_mul fk fl,
    log_nat_mul he ho] at budget
  have rem : log (exceptions A B y l) ≤ 9/16 * weight y l := by
    have hl' : (8 : ℝ) ≤ l := by exact_mod_cast hl
    have extra := mul_le_mul_of_nonneg_right hl' (log_nat_nonneg (y+l))
    unfold weight
    linarith only [log_exceptions_le hB A y l, extra]
  linarith only [budget, rem, (log_factorial_le k).trans (scale_mono hkH),
    (log_factorial_le l).trans (scale_mono hlH), offset_bound A B x y hkH hlH hH]

/-- The gap above 9/16 pays for an affine separation, for every
fixed slope independently of the two interval lengths. -/
theorem forced_slope (hk : 0 < k) (hl : 8 ≤ l) (hxy : x + k ≤ y)
    (hkH : k ≤ H) (hlH : l ≤ H) (hB : 0 < B) (hH : A+B+1 ≤ H)
    (hg : 3 * weight y l < 4 * log (Nat.gcd (P x k) (P y l)))
    (hs : 32 * (1 + (↑(A+B+1 : ℕ) : ℝ)) * (H * log H) ≤ weight y l) :
    (8 * (↑(A+B+1 : ℕ) : ℝ))⁻¹ * weight y l ≤
      H * log (apart (A*x) (B*y)) := by
  rw [inv_mul_le_iff₀ (by positivity : 0 < 8 * (↑(A+B+1 : ℕ) : ℝ))]
  linarith only [affine_budget hk hl hxy hkH hlH hB hH, hg, hs]

/-- One threshold for disjoint intervals of any lengths. No lower bound
on their length ratio is imposed. -/
theorem ordered_gcd (estimate : PairEstimate) :
    ∃ N : ℕ, ∀ x k y l : ℕ, N ≤ k → N ≤ l → x+k ≤ y →
      weight x k ≤ 8 * weight y l →
      (N:ℝ) * (↑(max k l) * log ↑(max k l)) ≤ weight y l →
      4 * log (Nat.gcd (P x k) (P y l)) ≤ 3 * weight y l := by
  by_contra! h
  choose x k y l hk hl hxy upper large share using h
  let H (n : ℕ) := max (k n) (l n)
  let W (n : ℕ) := weight (y n) (l n)
  have tk : Tendsto k atTop atTop := tendsto_atTop_mono hk tendsto_id
  have tl : Tendsto l atTop atTop := tendsto_atTop_mono hl tendsto_id
  have tH : Tendsto H atTop atTop := tendsto_atTop_mono (fun n => le_max_left _ _) tk
  have high (C : ℝ) : ∀ᶠ n in atTop, C * (H n * log (H n)) ≤ W n := by
    filter_upwards [tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop C)] with n hn
    exact (mul_le_mul_of_nonneg_right hn
      (mul_nonneg (Nat.cast_nonneg _) (log_nat_nonneg _))).trans (large n)
  have size : ∀ᶠ n in atTop, (0 < x n ∧ 0 < y n) ∧ W n ≤ 16 * (k n * log (x n)) ∧
      k n * log (x n) ≤ 16 * W n ∧ W n ≤ 16 * (l n * log (y n)) ∧
      l n * log (y n) ≤ 16 * W n := by
    filter_upwards [tk.eventually (eventually_ge_atTop 2),
      tl.eventually (eventually_ge_atTop 2), high 32] with n hk' hl' h'
    have g := (log_mono_nat (Nat.le_of_dvd (P_pos (x n) (k n))
      (Nat.gcd_dvd_left _ (P (y n) (l n))))).trans (log_P_weight _ _)
    have low : W n ≤ 8 * weight (x n) (k n) := by
      unfold W
      linarith only [share n, g, weight_nonneg (x n) (k n)]
    have b := balanced_pair (U := 8) (x := x n) (y := y n) (by decide)
      hk' hl' (by norm_num; exact h') (by norm_num; exact low) (by norm_num; exact upper n)
    norm_num at b
    exact b
  have small (ε : ℝ) (hε : 0 < ε) : ∀ᶠ n in atTop, H n * log (H n) < ε * W n := by
    filter_upwards [high (ε⁻¹+1),tH.eventually (eventually_ge_atTop 2)] with n hn hh
    have pos : 0 < (H n:ℝ)*log (H n) :=
      mul_pos (by positivity) (log_pos (Nat.one_lt_cast.mpr hh))
    rw [← inv_mul_lt_iff₀ hε]
    linarith only [hn,pos]
  have sep (A B : ℕ) (_ : 0 < A) (hB : 0 < B) :
      ∃ c : ℝ, 0 < c ∧ ∀ᶠ n in atTop,
        c * W n ≤ H n * log (apart (A*x n) (B*y n)) := by
    refine ⟨(8 * (↑(A+B+1 : ℕ) : ℝ))⁻¹, by positivity, ?_⟩
    filter_upwards [tk.eventually (eventually_gt_atTop 0),
      tl.eventually (eventually_ge_atTop 8), tH.eventually (eventually_ge_atTop (A+B+1)),
      high (32 * (1 + (↑(A+B+1 : ℕ) : ℝ)))] with n hk' hl' hh hn
    exact forced_slope hk' hl' (hxy n) (le_max_left _ _) (le_max_right _ _) hB hh (share n) hn
  obtain ⟨n,hn⟩ := (estimate x k y l W tk tl (size.mono fun _ h => h.1)
    ⟨16, by norm_num, size.mono fun _ h => h.2⟩ small sep (3/4) (by norm_num)).exists
  unfold W at hn
  linarith only [hn,share n]


theorem full_weight (x : ℕ) (hk : 0 < k) (hkH : k ≤ H) (hH : 2 ≤ H) :
    weight x k ≤ log (P x k) + 2 * (H * log H) := by
  have he := mul_le_mul_of_nonneg_left (log_mono_nat (Nat.le_succ x)) (Nat.cast_nonneg k)
  exact (weight_le x hk hkH hH).trans (add_le_add (he.trans (le_log_P _ _)) le_rfl)

/-- A disjoint three-block product identity at large height would
force the later member of one ordered pair to share too much. -/
theorem middle_cap (estimate : PairEstimate) :
    ∃ (B : ℝ) (N : ℕ), 0 < B ∧ 2 ≤ N ∧
      ∀ a b c s d : ℕ, N ≤ s → N ≤ d → a+s ≤ b → b+(s+d) ≤ c →
        P b (s+d) = P a s * P c d →
        log ↑(b+(s+d)) < B * log ↑(s+d) := by
  obtain ⟨N, bound⟩ := ordered_gcd estimate
  refine ⟨8*(N:ℝ)+128, max N 2, by positivity, le_max_right _ _, ?_⟩
  intro a b c s d hs hd hab hbc eq
  have hH : 2 ≤ s+d := by omega
  have hpos : 0 < (↑(s+d : ℕ) : ℝ) := Nat.cast_pos.mpr (by omega)
  let S := (↑(s+d : ℕ) : ℝ) * log ↑(s+d)
  have spos : 0 < S := mul_pos hpos (log_pos (Nat.one_lt_cast.mpr hH))
  by_contra! h
  have large : (8*(N:ℝ)+128)*S ≤ weight b (s+d) := by
    unfold S weight
    rw [mul_left_comm]
    exact mul_le_mul_of_nonneg_left h hpos.le
  have hns := mul_nonneg (Nat.cast_nonneg N) spos.le
  have mid : weight b (s+d) ≤ log (P b (s+d)) + 2*S :=
    full_weight b (by omega) le_rfl hH
  by_cases hv : weight b (s+d) ≤ 8*weight c d
  · have g := bound b (s+d) c d (by omega) (by omega) hbc hv (by
      rw [max_eq_left (by omega : d ≤ s+d)]
      change (N:ℝ)*S ≤ weight c d
      linarith only [hv,large,spos])
    have div : P c d ∣ P b (s+d) := by rw [eq]; exact dvd_mul_left _ _
    rw [Nat.gcd_eq_right div] at g
    have right : weight c d ≤ log (P c d) + 2*S :=
      full_weight c (by omega) (by omega) hH
    linarith only [g,right,large,hns,hv,spos]
  · have order : weight a s ≤ weight b (s+d) :=
      mul_le_mul (Nat.cast_le.mpr (by omega : s ≤ s+d))
        (log_mono_nat (by omega : a+s ≤ b+(s+d))) (log_nat_nonneg _) (Nat.cast_nonneg _)
    have g := bound a s b (s+d) (by omega) (by omega) hab
      (by linarith only [order,weight_nonneg b (s+d)]) (by
        rw [max_eq_right (by omega : s ≤ s+d)]
        change (N:ℝ)*S ≤ weight b (s+d)
        linarith only [large,spos,hns])
    have div : P a s ∣ P b (s+d) := by rw [eq]; exact dvd_mul_right _ _
    rw [Nat.gcd_eq_left div] at g
    rw [eq, log_nat_mul (P_pos a s) (P_pos c d)] at mid
    linarith only [g,mid,log_P_weight c d,hv,large,hns,spos]


/-- Polynomially bounded ends would give a prime with multiplicity
one in a square. This uses only the low-height singleton theorem. -/
theorem end_floor (D : ℝ) (hD : 0 < D) :
    ∃ J : ℕ, ∀ a b c s d : ℕ, J ≤ s+d → a+s ≤ b → b+(s+d) ≤ c →
      P b (s+d) = P a s * P c d → D * log ↑(s+d) < log ↑(c+d) := by
  obtain ⟨J,hJ,v,hv,low⟩ := polynomial_weight (show 0 < 3 by decide) hD
  refine ⟨J,?_⟩
  intro a b c s d h hab hbc eq
  let starts : Fin 3 → ℕ := fun i => if i.val = 0 then a else if i.val = 1 then b else c
  let lens : Fin 3 → ℕ := fun i => if i.val = 0 then s else if i.val = 1 then s+d else d
  have hw : width lens = s+d := by
    refine le_antisymm (Finset.sup_le fun i _ => ?_) (length_le_width lens 1)
    unfold lens
    split_ifs <;> omega
  have sep (i j : Fin 3) (hij : i < j) : starts i + lens i ≤ starts j := by
    unfold starts lens
    split_ifs <;> omega
  have sqr : Erdos930.IsPower (blocks starts lens) := by
    refine ⟨P b (s+d), 2, by decide, ?_⟩
    simp [blocks, Fin.prod_univ_succ, starts, lens, eq]
    ring
  by_contra! hsmall
  have each (i : Fin 3) : log ↑(starts i + lens i) ≤ D * log (width lens) := by
    rw [hw]
    refine le_trans (log_mono_nat ?_) hsmall
    unfold starts lens
    split_ifs <;> omega
  have pos : 0 < (width lens : ℝ) := Nat.cast_pos.mpr (by omega)
  exact not_power_of_singles
    ((mul_pos hv pos).trans_le (low starts lens (by omega) sep each)) sqr

/-- Separated equal entries must cross a fixed power curve. -/
theorem cross_curve :
    ∃ (B : ℝ) (J : ℕ), 0 < B ∧ 2 ≤ J ∧
      ∀ n K m k : ℕ, 2*K ≤ n → J ≤ k → k+J ≤ K → n+J ≤ m →
        n.choose K = m.choose k →
          log n < B * log K ∧ B * log k < log m := by
  obtain ⟨B,N,hB,hN,cap⟩ := middle_cap pair_estimate
  obtain ⟨F,floor_bound⟩ := end_floor (B+1) (by positivity)
  refine ⟨B, max N F, hB, by omega, ?_⟩
  intro n K m k hn hk hK hm heq
  let d := min k (m-n)
  let H := K-k+d
  let E := n-K+H
  have hd : max N F ≤ d := by unfold d; omega
  have hE : E ≤ m-d := by unfold E H d; omega
  have hc : P (n-K) H = P k (K-k) * P (m-d) d :=
    Pascal.collision hn (by omega) (by omega) heq
  have small : log E < B * log H :=
    cap k (n-K) (m-d) (K-k) d (by omega) (by omega) (by omega) hE hc
  have large := floor_bound k (n-K) (m-d) (K-k) d (by omega) (by omega) hE hc
  rw [Nat.sub_add_cancel (by omega : d ≤ m)] at large
  change (B+1) * log H < log m at large
  have hfar : k ≤ m-n := by
    by_contra! hnear
    have h₁ : m ≤ 2*E := by unfold E H d; omega
    have h₂ : 2 ≤ H := by unfold H; omega
    have h₃ : 0 < E := by omega
    have bad := log_mono_nat (h₁.trans (Nat.mul_le_mul_right E h₂))
    rw [log_nat_mul (by omega) h₃] at bad
    linarith only [large,small,bad]
  have hH : H = K := by unfold H d; omega
  have e : E = n := by unfold E; omega
  rw [e,hH] at small
  rw [hH] at large
  refine ⟨small,lt_of_le_of_lt ?_ large⟩
  exact mul_le_mul (by linarith) (log_mono_nat (show k ≤ K by omega))
    (log_nat_nonneg _) (by positivity)

/-- The folded triple contradiction, with a bound chosen before t. -/
theorem positive_range :
    ∃ C : ℕ, ∀ t : ℕ, 1 < t →
      {p : ℕ × ℕ | 1 ≤ p.2 ∧ p.2 < p.1 ∧ p.1.choose p.2 = t}.Finite ∧
      {p : ℕ × ℕ | 1 ≤ p.2 ∧ p.2 < p.1 ∧ p.1.choose p.2 = t}.ncard ≤ C := by
  obtain ⟨B,J,_,hJ,cross⟩ := cross_curve
  apply Pascal.count_bound J hJ
  intro n K m k r j hn hm _ hj hjk hkK hnm hmr e₁ e₂
  exact lt_asymm (cross n K m k hn (by omega) hkK hnm e₁).2
    (cross m k r j hm hj hjk hmr e₂).1

/-- Exact closed-index formulation, with finite cardinality asserted separately. -/
theorem singmaster :
    ∃ C : ℕ, ∀ t : ℕ, 1 < t →
      {p : ℕ × ℕ | 0 ≤ p.2 ∧ p.2 ≤ p.1 ∧ Nat.choose p.1 p.2 = t}.Finite ∧
      {p : ℕ × ℕ | 0 ≤ p.2 ∧ p.2 ≤ p.1 ∧ Nat.choose p.1 p.2 = t}.ncard ≤ C := by
  obtain ⟨C,hC⟩ := positive_range
  refine ⟨C, fun t ht => ?_⟩
  have he : {p : ℕ × ℕ | 0 ≤ p.2 ∧ p.2 ≤ p.1 ∧ Nat.choose p.1 p.2 = t} =
      {p : ℕ × ℕ | 1 ≤ p.2 ∧ p.2 < p.1 ∧ Nat.choose p.1 p.2 = t} := by
    ext ⟨n,k⟩
    simp only [Set.mem_setOf_eq]
    constructor
    · rintro ⟨_,h,e⟩
      have hk : k ≠ 0 := by
        rintro rfl
        rw [Nat.choose_zero_right] at e
        omega
      have hkn : k ≠ n := by
        rintro rfl
        rw [Nat.choose_self] at e
        omega
      exact ⟨by omega,by omega,e⟩
    · exact fun ⟨_,h,e⟩ => ⟨Nat.zero_le _,h.le,e⟩
  rw [he]
  exact hC t ht

end Astra

#print axioms Consecutive.Final.pair_estimate
#print axioms Consecutive.Power.polynomial_weight
#print axioms Astra.singmaster
