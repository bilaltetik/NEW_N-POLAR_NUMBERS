# Klasik Rasyonel Sayılar

$\mathbb{Q}$, $\mathbb{Z} \times (\mathbb{Z}\setminus\{0\})$ üzerinde tanımlanan denklik sınıflarının kümesidir. Her $(a, b), (c, d) \in \mathbb{Z} \times (\mathbb{Z}\setminus\{0\})$ için:

Denklik Bağıntısı:

$$(a, b) \sim (c, d) \iff ad = bc$$

Denklik Sınıfı:

$$[(a, b)] = \{(x, y) \in \mathbb{Z} \times (\mathbb{Z}\setminus\{0\}) : (a, b) \sim (x, y)\} \in \mathbb{Q}$$

Sınıf $a/b$ olarak yazılır.

İşlemler ($[(a, b)], [(c, d)] \in \mathbb{Q}$):

$$[(a, b)] + [(c, d)] = [(ad + bc,\ bd)]$$
$$[(a, b)] \cdot [(c, d)] = [(ac,\ bd)]$$

Ters:

$$[(a, b)] \neq 0 \Rightarrow [(a, b)]^{-1} = [(b, a)]$$

(Sıfır: $[(0, 1)]$. $[(a,b)]\neq 0 \iff a \neq 0$, bu yüzden $(b, a)$ geçerli bir çifttir.)




# $\mathbb{P}_n[\mathbb{Q}]$ Rasyonel Sayıları
$\mathbb{P}_n[\mathbb{Q}]$ Rasyonel Sayıları

$\mathbb{P}_n[\mathbb{Q}]$, $\mathbb{P}_n[\mathbb{Z}] \times (\mathbb{P}_n[\mathbb{Z}]\setminus\{0\})$ üzerinde tanımlanan denklik sınıflarının kümesidir.

Denklik Bağıntısı:

$$(a, b) \sim (c, d) \iff a \cdot d = b \cdot c$$


Denklik Sınıfı:

$W_i \cdot W_{(n-i) \bmod n} = W_{n \bmod n} = W_0$


$[(a, b)] = \{(x, y) : (a, b) \sim (x, y)\} \in \mathbb{P}_n[\mathbb{Q}]$

Çarpma: $[(a,b)]\cdot[(c,d)] = [(ac,\ bd)]$

Ters: $[(a,b)]\neq 0 \Rightarrow [(a,b)]^{-1} = [(b,a)]$, ve $(aW_i)^{-1} = a^{-1}W_{(n-i)\bmod n}$.

Toplama (temsilciler üzerinde): $\dfrac{a}{b}+\dfrac{c}{d} = \dfrac{ad + bc}{bd}$

*Halka değil ve toplamada kutupların sırası önemli*


örnek $10W_i/2W_j =  5 \cdot W_i W_{n-j}$

