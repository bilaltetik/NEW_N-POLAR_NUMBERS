#include "polar.hpp"
#include <cmath>

// Pow fonksiyonu
template <size_t N>
POLAR<N> POLAR<N>::pow(double exponent) const {
    uint64_t s = this->getSign();
    double m = this->getMagnitude();

    // Sayı kısmını klasik yöntemle pow alsın
    double result_mag = std::pow(m, exponent);

    // Sign'ı üs ile çarp ve modunu al: (s * exponent) mod N
    double raw_sign_mult = static_cast<double>(s) * exponent;
    
    uint64_t result_sign;
    if (N > 0) {
        double modded = std::fmod(raw_sign_mult, static_cast<double>(N));
        if (modded < 0) modded += static_cast<double>(N);
        result_sign = static_cast<uint64_t>(std::round(modded)) % N;
    } else {
        result_sign = (raw_sign_mult > 0) ? static_cast<uint64_t>(raw_sign_mult) : 0;
    }

    return POLAR<N>::from_raw(result_sign, result_mag);
}

// Inv fonksiyonu (Çarpımsal ters / Multiplicative Inverse)
// "sayıyı klasik yöntemlerle 1 bölüsünü bulsun signin 1 bölüsü ise N - sign mod N"
template <size_t N>
POLAR<N> POLAR<N>::inv() const {
    double m = this->getMagnitude();
    uint64_t s = this->getSign();

    // Sayının klasik 1 bölüsü (1.0 / m)
    double result_mag = (m != 0.0) ? (1.0 / m) : 0.0;

    // Sign'ın 1 bölüsü: N - sign mod N
    uint64_t result_sign = 0;
    if (N > 0) {
        int64_t inv_s = static_cast<int64_t>(N) - static_cast<int64_t>(s);
        result_sign = static_cast<uint64_t>((inv_s % static_cast<int64_t>(N) + static_cast<int64_t>(N)) % static_cast<int64_t>(N));
    }

    return POLAR<N>::from_raw(result_sign, result_mag);
}


template <size_t N>
POLAR<N> POLAR<N>::exp() const {
    const uint64_t j = this->get_sign() % N;
    POLAR<N> result = POLAR<N>::from_raw(0, 0.0);

    double inv_fact = 1.0;
    result += POLAR<N>(inv_fact, 0);

    for (uint64_t k = 1; k <= 21; ++k) {
        inv_fact /= static_cast<double>(k);
        const uint64_t sign = (j * k) % N;
        result += POLAR<N>(inv_fact, sign);
    }

    return result;
}

template <size_t N>
POLAR<N> POLAR<N>::powButPolarOfBaseIsFirstPolar(const POLAR<N>& exponent) const {
    double lna = std::log(this->getMagnitude());

    //a^Wnb = e^(Wnb*ln(a))
    return POLAR<N>(lna*exponent.getMagnitude(), exponent.getSign()).exp();
}

// Explicit instantiation 

template class POLAR<64>;
template class POLAR<100>;
