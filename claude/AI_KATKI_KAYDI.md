# AI Katkı Kaydı

Bu dosya, AI asistanı Claude'un (Anthropic) bu projeye yaptığı her katkının ayrıntılı kaydıdır.
Kurallar: `claude/KURALLAR.md`.

**Başlangıç durumu:** Bu kayıt başlamadan önceki tüm içerik (commit `3f6e89c`, 7 Aralık 2026 ve öncesi) Bilal Tetik'in reposundadır. Bu kayıttaki Claude oturumları o içeriğe dokunmamıştır. O tarihten önce farklı araçlarla alınmış AI yardımı (örneğin `motivasyon.md`'de anılan Claude sohbeti, README'deki "AI ile yazıldı" notu) bu kaydın kapsamı dışındadır ve burada belgelenmemiştir.

---

## Kayıt 001 — 16 Aralık 2026

**Oturum:** https://claude.ai/code/session_011VtUCzE4wkTkZunru1YBAQ

### 001.1 Repo incelemesi (salt okuma)
- **İstek:** "Bu repoyu şimdilik sadece oku."
- **Yapılan:** Tüm belgeler ve kaynak kodu okundu, hiçbir dosya değiştirilmedi. Özet ve hata listesi sohbette raporlandı.
- **Fikir kaynağı:** İnceleme ve tespitler Claude'a ait. İncelenen içerik Bilal Tetik'e ait.
- **Karar:** Beklemede (düzeltmeler henüz yapılmadı).

Raporlanan kod tespitleri (hiçbiri henüz düzeltilmedi):
1. `src/polar_pow.cpp` `exp()`: seri büyüklüğü (x) kullanmıyor, terimler `1/k!`. Sonuç hep `e^{W_j·1}`.
2. `src/polar_overload.cpp` çarpma: kutup `s1 + s2 - 1`. Belgelerdeki 0'dan başlayan indislerle `(s1 + s2) mod N` olmalı.
3. `src/polar.cpp` yapıcı: `sign_val > 2` kontrolü, `sign_val >= N` olmalı.
4. `pow(const POLAR&)` bildirilmiş, tanımlanmamış.
5. Küçük notlar: boş `main.cpp`, üç dosyada tekrarlanan açık örnekleme, düşük mantis bitlerinin atılması.
6. `build_dir/` (Windows derleme çıktıları) repoda.

Raporlanan belge tespitleri:
- `okubeni.md` `rezonans.md` diyor, dosya adı `00_6_12_26_rezonans.md`. `sanasyonel.md` README tablosunda yok.
- `5_12_26_karmaşıklı marmaşıklı.md`: küpkök bölümünde `(W_1)^{1/2}` yazımı `1/3` olmalı.

### 001.2 Matematiksel gözlemler (Fikir: Claude, karar: beklemede)
- **i₁'in mertebesi:** `i₁³ = W₁` ise `i₁⁹ = W₁³ = W₀`. Taslaktaki "9 değil 12 olmalıydı" notu hatalı görünüyor, mertebe 9.
- **ℙₙ denklik bağıntısı:** `tam.md`'de denklik sınıfları var ama `~` bağıntısı tanımlanmamış.
- **Çok terimli toplama:** İkili kutup toplamı birden fazla sıfır olmayan bileşenli diziler için değer vermiyor. Normal form ya da sıra tanımı gerekiyor.
- **ℙₙ[ℚ] geçişlilik:** Toplama birleşmeli olmadığı için `ad = bc` bağıntısının geçişliliği ve toplamanın iyi tanımlılığı açık soru.

### 001.3 Bilgi araştırması
- **İstek:** Levent Alpöge ve Riemann hipotezi hakkında bilgi.
- **Yapılan:** Web araması yapıldı, sonuçlar kaynaklarıyla sohbette özetlendi. Repoya bir şey eklenmedi.

### 001.4 İş bölümü ve kurallar
- **İstek:** AI ile Bilal Tetik'in işlerini ayırmak ve AI katkılarını delil olarak raporlamak. Tanım ve ispatları Lean'de de saklamak.
- **Yapılan:** İş bölümü, kayıt biçimi ve Lean katman ayrımı önerildi (Claude). Bilal Tetik onayladı. `claude/KURALLAR.md` ve bu dosya oluşturuldu.
- **Fikir kaynağı:** Ayrım ihtiyacı ve Lean'de saklama fikri: Bilal Tetik. Kural ayrıntıları ve dosya düzeni: Claude.
- **Karar:** Kabul.
