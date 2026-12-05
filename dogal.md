# Natural Numbers

$\mathbb{N}$ is the set of natural numbers. Let $\mathcal{I}$ be the family of sets containing $0 = \emptyset$ and closed under the successor operation:

1. **Rule:** $\emptyset \in X$
2. **Rule:** $n \in X \Rightarrow s(n) \in X$
3. **Rule:** $\mathbb{N} = \bigcap_{X \in \mathcal{I}} X$

**Successor:**
$$s(n) = n \cup \{n\}$$

$$1 = s(0), \quad 2 = s(1), \dots$$

**Cardinality:**
$$|A| = n \in \mathbb{N} \iff \exists f : A \xrightarrow{\sim} n \quad (\text{bijection})$$

**Addition and Multiplication ($a, b \in \mathbb{N}$):**
$$a + b = \bigl|(a \times \{0\}) \cup (b \times \{1\})\bigr|$$
$$a \cdot b = |a \times b|$$