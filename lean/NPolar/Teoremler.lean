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

/-- T6a — n ≥ 3'te somut birleşmeme örneği: `(2W₀ + W₁) + W₂ ≠ 2W₀ + (W₁ + W₂)`
    (soldan sonuç 0, sağdan sonuç 2W₀).
    FİKİR: Bilal Tetik (n = 3 örneği, 17 Aralık 2026; önceki sürüm commit `db15d16`).
    İFADE (genel n): Claude yazdı — Bilal Tetik onaylayacak. (Onay: [ ])
    İSPAT: Bilal Tetik yazacak. -/
theorem not_add_assoc_ge3 (n : Nat) (h : 3 ≤ n) :
    let x : P n := P.mk' 2 ⟨0, by omega⟩
    let y : P n := P.mk' 1 ⟨1, by omega⟩
    let z : P n := P.mk' 1 ⟨2, by omega⟩
    P.add (P.add x y) z ≠ P.add x (P.add y z) := by
  sorry

/-- T6 — n ≥ 3'te toplama birleşmeli DEĞİL. (Onay: [ ]) -/
theorem not_add_assoc (h : 3 ≤ n) : ¬ ∀ x y z : P n, x + y + z = x + (y + z) := by
  sorry

/-- T7 — Toplama yalnızca n = 2'de birleşmelidir: n = 2 için birleşmeli, n ≥ 3 için değil
    (ℙₙ zaten n ≥ 2 için tanımlı).
    FİKİR: Bilal Tetik (n = 2 klasik ℤ'dir, n ≥ 3'te birleşme yok; n = 0, 1 dışarıda; 17 Aralık 2026).
    İFADE: Claude yazdı — Bilal Tetik onaylayacak. (Onay: [ ])
    İSPAT: Bilal Tetik yazacak (yönler `add_assoc_two` ve `not_add_assoc_ge3`'ten çıkar). -/
theorem add_assoc_iff (n : Nat) [NGe2 n] :
    (∀ x y z : P n, x + y + z = x + (y + z)) ↔ n = 2 := by
  sorry

end NPolar
