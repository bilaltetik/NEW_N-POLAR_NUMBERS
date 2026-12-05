# n-Kutuplu Sayılar: Bilal Yorumu

Neden sadece iki yön var, neden üç değil? Bu proje, tek boyutta n yönlü (kutuplu) bir sayı sisteminin tutarlı olup olmayacağını araştırır. $\pm$ işareti yerine $W_0, \dots, W_{n-1}$ kutupları kullanılır; $n=2$ için klasik tam sayılar elde edilir.

"Bilal yorumu" adı, çok kutuplu toplamanın tek olası tanım olmadığını belirtir. Bu sistem karmaşık sayılar ya da $x^n-1$'in kökleri değildir: çarpma yapısı $\mathbb{Z}/n$ ile aynıdır, toplama farklıdır.

## Durum (6 Aralık 2026)

Devam eden çalışma. Çözülmemiş sorunlar saklanmıyor, `rezonans.md`'de.

- Tam sayılar: tanımlı (`tam.md`)
- Rasyoneller: tanımlı, iyi tanımlılık ispatları yazılacak
- Karmaşık genişleme ($i^3=W_1$): taslak
- Üs alma $a^{bW_j}$: çözülmedi

## Dosyalar

| Dosya | İçerik |
|---|---|
| `motivasyon.md` | Projenin çıkış sorusu ve tasarım kararları |
| `dogal.md` | Doğal sayılar (küme teorisi) |
| `tam.md` | Klasik ve $\mathbb{P}_n$ tam sayıları |
| `5_12_26_karmaşıklı_marmaşıklı.md` | Karmaşık genişleme taslağı |
| `00_6_12_26_rezonans.md` | Üs almadaki açık sorun ve deney sonuçları |
| `polar*.cpp`, `polar.hpp`, `main.cpp` | C++ denemesi (`POLAR<N>`), taslak |

## Önceki proje

[TRI-POLARED-NUMBERS](https://github.com/WEEIIR/TRI-POLARED-NUMBERS): 3 kutuplu ilk sürüm (TRIW, TRIFLOAT32).

## Lisans

Kod: Apache 2.0 (`LICENSE`). Yazılı belgeler için ayrı lisans seçilecekse burada belirt.

## Atıf

Bilal Tetik