/-
  ℙₙ[ℤ]'nin Lean çevirisi (Mathlib'siz, yalnızca Lean çekirdeği).

  Tanımların kaynağı : Bilal Tetik — `tam.md` (ikili kutup toplamı, çarpma,
                       soldan katlama ile `~` tanımı; onay: 17 Aralık 2026).
  Lean çevirisi      : Claude (AI), oturum
                       https://claude.ai/code/session_011VtUCzE4wkTkZunru1YBAQ
  Onaylayan          : Bilal Tetik (teorem ifadelerini `Teoremler.lean`'de onaylar).

  Not: Bu dosyadaki iki çeviri tercihi Bilal Tetik'in ONAYINI BEKLİYOR:
    (1) Aynı kutuplu toplam:  aWᵢ + bWᵢ = (a+b)Wᵢ  (`tam.md`'de açıkça yazılı değil).
    (2) Eleman gösterimi: sıfır ya da (büyüklük > 0, kutup) — sıfırın tek temsili olsun diye.
-/

namespace NPolar

/-- ℙₙ yalnızca n ≥ 2 için tanımlıdır (Bilal Tetik, 17 Aralık 2026). -/
class NGe2 (n : Nat) : Prop where
  two_le : 2 ≤ n

/-- ℙₙ[ℤ] elemanı: sıfır ya da büyüklüğü pozitif tek kutuplu `k·Wᵢ`. (Kutuplar 0'dan başlar.) -/
inductive P (n : Nat) where
  | zero : P n
  | pole (k : Nat) (hk : 0 < k) (i : Fin n) : P n
  deriving DecidableEq

variable {n : Nat}

/-- `k·Wᵢ`; `k = 0` ise sıfır. -/
def P.mk' (k : Nat) (i : Fin n) : P n :=
  if h : 0 < k then .pole k h i else .zero

/-- İkili kutup toplamı (`tam.md`). -/
def P.add : P n → P n → P n
  | .zero, y => y
  | x, .zero => x
  | .pole a _ i, .pole b _ j =>
      if i = j then P.mk' (a + b) i            -- (1) onay bekliyor
      else if b < a then P.mk' (a - b) i       -- a ⊃ b : |a∖b| Wᵢ
      else if a < b then P.mk' (b - a) j       -- a ⊂ b : |b∖a| Wⱼ
      else .zero                                -- a = b : 0

/-- Çarpma: `aWᵢ · bWⱼ = (a·b) W_{(i+j) mod n}`. -/
def P.mul : P n → P n → P n
  | .pole a ha i, .pole b hb j =>
      .pole (a * b) (Nat.mul_pos ha hb) ⟨(i.val + j.val) % n, Nat.mod_lt _ i.pos⟩
  | _, _ => .zero

instance : Add (P n) := ⟨P.add⟩
instance : Mul (P n) := ⟨P.mul⟩

/-- Dizi `(a₀, …, aₙ₋₁)`'in değeri: soldan katlama
    `((a₀W₀ + a₁W₁) + a₂W₂) + …` (`tam.md`'deki `~` tanımı). -/
def value (a : Fin n → Nat) : P n :=
  (List.finRange n).foldl (fun acc i => acc + P.mk' (a i) i) .zero

/-- `(a₀,…) ~ (b₀,…)` ⟺ soldan katlama değerleri eşit. -/
def Equiv (a b : Fin n → Nat) : Prop := value a = value b

end NPolar
