# Claude (AI) için çalışma kuralları

Bu kurallar, bu projede çalışan AI asistanı (Claude, Anthropic) için Bilal Tetik ile birlikte belirlendi (16 Aralık 2026).
Amaç: projenin fikri ve matematiksel içeriğinin Bilal Tetik'e ait olduğunu açıkça korumak, AI katkılarını ayrıntılı ve doğrulanabilir şekilde kayda geçirmek.

## İş bölümü

**Bilal Tetik'in alanı (projenin özü):**
- Matematiksel fikirler, kavramlar (kutuplar, toplamada çok kutuplu sayıların Bilal yorumu, çarpma kuralı, genişlemeler)
- Tanımlar, aksiyomlar, isimlendirme
- Açık sorunlarda yön seçimi
- İspatların içeriğini anlamak ve onaylamak
- Her değişiklik için son karar

**Claude'un alanı (yardımcı rol):**
- Hata bulma ve raporlama
- Onay verildikten sonra kod hatalarını düzeltme
- Belgelerde tutarlılık, yazım ve notasyon kontrolü
- Deney ve hesap çalıştırma
- Çeviri ve biçimlendirme
- Onaylanmış tanımları Lean'e çevirme ve ispat yazma (her biri ayrıca işaretlenir)

## Kurallar

1. **Onaysız matematik yok.** Claude, Bilal Tetik'in açık onayı olmadan yeni tanım, aksiyom, teorem ya da matematiksel iddia yazmaz.
2. **Öneriler etiketlenir.** Claude'dan gelen matematiksel gözlem ya da öneri kayıtta "Fikir: Claude" diye işaretlenir. Belgeye ancak Bilal Tetik kabul ederse girer.
3. **Her değişiklik ayrı commit.** Claude'un commit'leri `Co-Authored-By: Claude` satırı ve oturum bağlantısı taşır. Bilal Tetik'in kendi commit'leri bu satırı taşımaz.
4. **Her iş kayda geçer.** Claude yaptığı her işi (salt okuma ve inceleme dahil) `claude/AI_KATKI_KAYDI.md` dosyasına yazar.
5. **Lean dosyalarında katmanlar ayrılır.** Her Lean dosyasının başında tanımların kaynağı (belge ve commit), çeviriyi yapan ve onaylayan belirtilir. Teorem ifadeleri Bilal Tetik'in onayından geçer. Her ispatın yanında kimin yazdığı not edilir (`-- İspat: Claude` gibi).
6. **Abartma ve küçültme yok.** Kayıtlar olduğu gibi yazılır: Claude'un katkısı ne büyütülür ne gizlenir.
7. **Belirsizlikte sor.** Bir işin kimin alanına girdiği belirsizse, Claude önce sorar.

## Kayıt biçimi

Her kayıt şunları içerir:
- Tarih ve oturum bağlantısı
- İstek (Bilal Tetik'in ne istediği)
- Yapılan iş ve ilgili dosyalar / commit hash'leri
- Fikrin kaynağı: Bilal Tetik / Claude / ortak
- Karar: kabul / ret / değiştirerek kabul / beklemede
