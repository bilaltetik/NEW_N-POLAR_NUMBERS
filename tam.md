# Klasik Tam Sayılar

$\mathbb{Z}$, $\mathbb{N} \times \mathbb{N}$ üzerinde tanımlanan denklik sınıflarının kümesidir. Her $(a, b), (c, d) \in \mathbb{N} \times \mathbb{N}$ için:

**Denklik Bağıntısı:**
$$(a, b) \sim (c, d) \iff a + d = b + c$$

**Denklik Sınıfı:**
$$[(a, b)] = \{(x, y) \in \mathbb{N} \times \mathbb{N} : (a, b) \sim (x, y)\} \in \mathbb{Z}$$

**Küme İlişkisiyle Değer Karşılığı:**
- $a \supset b \Rightarrow [(a, b)] = +|a \setminus b|$
- $a \subset b \Rightarrow [(a, b)] = -|b \setminus a|$
- $a = b \Rightarrow [(a, b)] = 0$

**İşlemler ($[(a, b)], [(c, d)] \in \mathbb{Z}$):**
$$[(a, b)] + [(c, d)] = [(a + c, b + d)]$$
$$[(a, b)] \cdot [(c, d)] = [(ac + bd, ad + bc)]$$

---

# $\mathbb{P}_n$ Tam Sayıları 
## $\mathbb{P}_n[\mathbb{Z}]$ 


*Toplamada çok kutuplu sayıların Bilal yorumu*

$n \ge 2$ için $\mathbb{P}_n$, $\mathbb{N}^n$ üzerinde tanımlanan denklik sınıflarının kümesidir. Her $(a_0, a_1, \dots, a_{n-1}), (b_0, b_1, \dots, b_{n-1}) \in \mathbb{N}^n$ için:

$$[(a_0, \dots, a_{n-1})] = \{(x_0, \dots, x_{n-1}) \in \mathbb{N}^n : (a_0, \dots, a_{n-1}) \sim (x_0, \dots, x_{n-1})\} \in \mathbb{P}_n$$

**Birim Kutuplar ($j \in \{0, 1, \dots, n-1\}$):**
- $(0, 0, \dots, 0) \sim 0$
- $(a, 0, \dots, 0) \sim aW_0$
- $(0, a, \dots, 0) \sim aW_1$
- $\dots$
- $(0, 0, \dots, a) \sim aW_{n-1}$

**İkili Kutup Toplamı ($i, j \in \{0, \dots, n-1\}, \; i \neq j$):**
$$\begin{aligned}
a \supset b &\Rightarrow aW_i + bW_j = |a \setminus b|W_i \\
a \subset b &\Rightarrow aW_i + bW_j = |b \setminus a|W_j \\
a = b &\Rightarrow aW_i + bW_j = 0
\end{aligned}$$

**Çok Terimli Diziler ve Denklik (soldan katlama):**

$\mathbb{N}^n$'deki bir dizi, bileşenleri kutup indisi sırasıyla **soldan katlanarak** bir değere bağlanır. Toplama birleşmeli olmadığı için bu sıra tanımın parçasıdır:

$$(a_0, a_1, \dots, a_{n-1}) \sim \Bigl(\bigl((a_0W_0 + a_1W_1) + a_2W_2\bigr) + \dots + a_{n-1}W_{n-1}\Bigr)$$

Örneğin $n=3$ için $(a, b, c) \sim \bigl((aW_0 + bW_1) + cW_2\bigr)$. İki dizi, katlama değerleri eşitse denktir. Toplama değişmelidir (abelyen) ama birleşmeli değildir.

*Not: $n \ge 3$ için (örneğin $\mathbb{P}_3$'te) ikili sadeleştirme kuralıyla tanımlanan toplamada **birleşme özelliği yoktur**, çarpmada **birleşme özelliği vardır**.*

**Önerme: Toplama abelyendir ($x + y = y + x$).**

*İspat.*
1. $x = 0$ ise $x + y = y$ ve $y + x = y$ dir.
2. $y = 0$ ise $x + y = x$ ve $y + x = x$ dir.
3. $x$ ve $y$ $0$'dan farklı ise $x = aW_i$ ve $y = bW_j$ olsun.
   - 3a. $i = j$ için $x + y = (a + b)W_i = (b + a)W_j = y + x$ (doğal sayı toplaması).
   - 3b. $i \neq j$ ve $a > b$ için $x + y = (a - b)W_i$ (doğal sayı farkı).
   - 3c. $i \neq j$ ve $b \ge a$ için $x + y = (b - a)W_j$ (doğal sayı farkı).

   3b ve 3c'de işlem sıradan bağımsız, büyüklüğe göre yapılmıştır.

O zaman her durumda $x + y = y + x$. $\blacksquare$

**Çarpma İşlemi:**
$$aW_i \cdot bW_j = (a \cdot b) W_{(i + j) \bmod n}$$

**Örnek: $\mathbb{P}_3$ ($W_j \in \mathbb{P}_3$) Çarpım Tablosu**
$$
\begin{array}{c|ccc}
\cdot & W_0 & W_1 & W_2 \\
\hline
W_0 & W_0 & W_1 & W_2 \\
W_1 & W_1 & W_2 & W_0 \\
W_2 & W_2 & W_0 & W_1
\end{array}
$$