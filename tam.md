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
*Toplamada çok kutuplu sayıların Bilal yorumu*

$\mathbb{P}_n$, $\mathbb{N}^n$ üzerinde tanımlanan denklik sınıflarının kümesidir. Her $(a_0, a_1, \dots, a_{n-1}), (b_0, b_1, \dots, b_{n-1}) \in \mathbb{N}^n$ için:

**Denklik Bağıntısı:**
Tüm bileşenlerden aynı doğal sayının eklenip çıkarılması sınıfı değiştirmez:
$$(a_0, \dots, a_{n-1}) \sim (b_0, \dots, b_{n-1}) \iff \exists k \in \mathbb{N}, \forall i \in \{0, \dots, n-1\} : a_i + k = b_i \quad \text{veya} \quad b_i + k = a_i$$

**Denklik Sınıfı:**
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

*Not: $n \ge 3$ için (örneğin $\mathbb{P}_3$'te) ikili sadeleştirme kuralıyla tanımlanan toplamada **birleşme özelliği yoktur**, çarpmada **birleşme özelliği vardır**.*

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