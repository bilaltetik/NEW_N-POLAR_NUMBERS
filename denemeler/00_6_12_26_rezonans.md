# Rezonans: $a^{bW_j}$ üs alma sorunu

## Tanım (denenen)

$a^{bW_j} = e^{W_j \cdot b\ln a} = \sum_{k\ge0} \dfrac{x^k}{k!}\,W_{(jk) \bmod n}$, burada $x = b\ln a$.

Seri soldan sağa ($k=0$'dan yukarı) ikili kutup toplamıyla katlanır. Toplama birleşmediği için sıra tanımın parçasıdır.

## Sorun

Beklenen kimlik: $(a^{W_2 b})^{W_1} = a^{W_2W_1 b} = a^b$.

$n=3$, $a=2$, $b=3$ için:
- $2^{3W_2}$ yaklaşık $0{,}033\,W_0$ çıkıyor (büyüklük $e^x$'e göre çok küçük, kutup $W_0$).
- $4W_2$ ($x=4\ln2$) için yaklaşık $0{,}0505\,W_1$.
- Beklenen sonuç $8W_0$, büyüklük de uyuşmuyor.

**Asıl sorun (Bilal):** $a^{bW_j}$ sonucunun $W_0$ kutbuna düşmesi.

## Ölçüm: ne zaman oluyor?

Soru: sadece $ab = kn$ iken mi, daha sık mı?

Deney: $n=3,4,5,6$; $a\in\{2,3,5\}$; $b\in\{1..12\}$; $j=1$; $x=b\ln a$.
"Rezonans" = sonuç büyüklüğünün $e^x$'in %5'inden küçük kalması.

| n | rezonans (36 durumdan) | bunlardan $ab\equiv0 \pmod n$ |
|---|---|---|
| 3 | 34 | 19 |
| 4 | 35 | 12 |
| 5 | 35 | 16 |
| 6 | 35 | 12 |

Sonuç: $ab=kn$ özel değil, sadeleşme neredeyse her durumda var.

## Gözlemler

1. $n\ge3$'te büyüklük hızla çöküyor ($x$ büyüdükçe $10^{-5}$ ve altı). Farklı kutuplu terimler birbirini götürüyor.
2. Kutup sıraya bağlı: ileri katlama ile geri katlama farklı kutup veriyor (örn. $n=3$, $a=2$, $b=9$: ileri $W_2$, geri $W_0$).
3. $n=2$'de küçük büyüklük doğru: $e^{W_1x}=e^{-x}$, yani $2^{-3}=1/8$. Klasikle uyumlu, sorun $n\ge3$'te.

## Neden bozuluyor (hipotez)

$e^{u+v}=e^ue^v$ klasikte toplamanın birleşmeli olmasına dayanıyor. Burada toplama birleşmediği için bu özellik, ondan türeyen $(a^y)^z=a^{yz}$ de kırılıyor.

## Seçenekler

1. Kimlikleri tanım yap: $a^{bW_j}$'nin sağlaması gereken kimlikleri yaz, tanım onlardan çıksın (analoji ile türetme yöntemine en yakını).
2. Seriyi birleşmeli bir temsilde topla, sonda normal forma indir ($\mathbb{P}_n$ toplamı kullanılmaz).
3. Kutuplu üsleri tanımsız bırak, sadece tam sayı kutup üsleri.

## Açık sorular

- $(x^y)^z=x^{yz}$ testi için $mW_s$ biçimli bir sayının logaritması tanımlı değil.
- Sonucun $W_0$'a düşmesinin neden olduğu / nasıl önleneceği.