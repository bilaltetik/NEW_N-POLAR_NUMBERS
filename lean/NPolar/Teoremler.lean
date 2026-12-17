/-
  ℙₙ[ℤ] teorem ifadeleri.

  İFADELER : Claude (AI) yazdı — Bilal Tetik onaylayacak (onay satırları aşağıda).
  İSPATLAR : Bilal Tetik yazacak. `sorry` = henüz ispatlanmadı.
  Oturum   : https://claude.ai/code/session_011VtUCzE4wkTkZunru1YBAQ

  Kanıt: ifadelerin n = 2,3,4,5 ve büyüklük ≤ 5 için doğru/yanlış olduğu
  brute-force ile denendi (bkz. `claude/AI_KATKI_KAYDI.md`, Kayıt 002). Bu ispat DEĞİLDİR.
-/
import NPolar.Tam

namespace NPolar

/-- ℙₙ yalnızca n ≥ 2 için tanımlı (Bilal Tetik, 17 Aralık 2026): bütün teoremler bu varsayımı taşır. -/
instance : NGe2 2 := ⟨Nat.le_refl 2⟩

variable {n : Nat} [NGe2 n]

/-- T1 — Toplama değişmeli. (Onay: [ ]) -/
theorem add_comm' (x y : P n) : x + y = y + x := by
  sorry

/-- T2 — Çarpma birleşmeli. (Onay: [ ]) -/
theorem mul_assoc' (x y z : P n) : x * y * z = x * (y * z) := by
  sorry

/-- T3 — Çarpma değişmeli. (Onay: [ ]) -/
theorem mul_comm' (x y : P n) : x * y = y * x := by
  sorry

/-- T4 — Dağılma: `x·(y+z) = x·y + x·z`. (Onay: [ ]) -/
theorem mul_add' (x y z : P n) : x * (y + z) = x * y + x * z := by
  sorry

/-- T5 — n = 2'de (klasik ℤ) toplama birleşmeli. (Onay: [ ]) -/
theorem add_assoc_two (x y z : P 2) : x + y + z = x + (y + z) := by
  sorry

/-- T6a — n = 3'te somut birleşmeme örneği: `(2W₀ + W₁) + W₂ = 0 ≠ 2W₀ = 2W₀ + (W₁ + W₂)`.
    İFADE ve İSPAT: Bilal Tetik (17 Aralık 2026).
    (Claude yalnızca dosyaya ekledi; `T6` ile ad çakışmasın diye adı `not_add_assoc_three` yapıldı.) -/
theorem not_add_assoc_three :
    let x : P 3 := P.mk' 2 0
    let y : P 3 := P.mk' 1 1
    let z : P 3 := P.mk' 1 2
    P.add (P.add x y) z ≠ P.add x (P.add y z) := by
  decide

/-- T6 — n ≥ 3'te toplama birleşmeli DEĞİL. (Onay: [ ]) -/
theorem not_add_assoc (h : 3 ≤ n) : ¬ ∀ x y z : P n, x + y + z = x + (y + z) := by
  sorry

end NPolar
