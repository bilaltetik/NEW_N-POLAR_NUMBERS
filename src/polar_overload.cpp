#include "polar.hpp"

// Toplama operatörleri
template <size_t N>
POLAR<N>& POLAR<N>::operator+=(const POLAR<N>& other) {
    uint64_t s1 = this->getSign();
    uint64_t s2 = other.getSign();
    double m1 = this->getMagnitude();
    double m2 = other.getMagnitude();

    uint64_t result_sign;
    double result_mag;

    if (s1 == s2) {
        result_sign = s1;
        result_mag = m1 + m2;
    } else {
        if (m1 >= m2) {
            result_sign = s1;
            result_mag = m1 - m2;
        } else {
            result_sign = s2;
            result_mag = m2 - m1;
        }
    }

    *this = POLAR<N>::from_raw(result_sign, result_mag);
    return *this;
}

template <size_t N>
POLAR<N> POLAR<N>::operator+(const POLAR<N>& other) const {
    POLAR<N> result = *this;
    result += other;
    return result;
}

// Çarpma operatörleri
template <size_t N>
POLAR<N>& POLAR<N>::operator*=(const POLAR<N>& other) {
    uint64_t s1 = this->getSign();
    uint64_t s2 = other.getSign();
    double m1 = this->getMagnitude();
    double m2 = other.get_magnitude();

    double result_mag = m1 * m2;
    
    int64_t raw_sign = static_cast<int64_t>(s1) + static_cast<int64_t>(s2) - 1;
    uint64_t result_sign;
    if (N > 0) {
        result_sign = static_cast<uint64_t>((raw_sign % static_cast<int64_t>(N) + static_cast<int64_t>(N)) % static_cast<int64_t>(N));
    } else {
        result_sign = (raw_sign > 0) ? static_cast<uint64_t>(raw_sign) : 0;
    }

    *this = POLAR<N>::from_raw(result_sign, result_mag);
    return *this;
}

template <size_t N>
POLAR<N> POLAR<N>::operator*(const POLAR<N>& other) const {
    POLAR<N> result = *this;
    result *= other;
    return result;
}

// Bölme operatörleri (/ ve /=) -> a / b = a * b.inv()
template <size_t N>
POLAR<N>& POLAR<N>::operator/=(const POLAR<N>& other) {
    *this *= other.inv();
    return *this;
}

template <size_t N>
POLAR<N> POLAR<N>::operator/(const POLAR<N>& other) const {
    POLAR<N> result = *this;
    result /= other;
    return result;
}

// Explicit instantiation
template class POLAR<64>;
template class POLAR<100>;
