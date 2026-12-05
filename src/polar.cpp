#include "polar.hpp"
#include <iostream>
#include <iomanip>
#include <stdexcept>

template <size_t N>
POLAR<N>::POLAR(double value, uint64_t sign_val) {
    if (N < 2) {
        throw std::invalid_argument("Hata: 'sayi' 2'den kucuk olamaz!");
    }
    if (sign_val > 2) {
        throw std::out_of_range("Hata: sign degeri 2'den buyuk olamaz!");
    }

    constexpr size_t s_bits = compute_sign_bits();
    constexpr size_t rem_bits = 64 - s_bits;

    uint64_t sign_masked = sign_val & ((1ULL << s_bits) - 1);
    
    union {
        double d;
        uint64_t u;
    } converter;
    converter.d = value;

    uint64_t data_shifted = converter.u >> (64 - rem_bits);
    data = (sign_masked << rem_bits) | data_shifted;
}

template <size_t N>
uint64_t POLAR<N>::getData() const { return data; }

template <size_t N>
uint64_t POLAR<N>::getSign() const { 
    return get_sign(); 
}

template <size_t N>
double POLAR<N>::getMagnitude() const {
    return get_magnitude();
}

template <size_t N>
double POLAR<N>::to_unsigned_double() const { return get_magnitude(); }

template <size_t N>
POLAR<N>::operator double() const { return get_magnitude(); }

template <size_t N>
void POLAR<N>::display() const {
    uint64_t s = getSign();
    std::cout << "POLAR<" << N << "> [Sign: " << s 
              << ", Magnitude: " << std::setprecision(4) << to_unsigned_double() 
              << ", Hex: 0x" << std::hex << data << std::dec << "]\n";
}

// Explicit instantiation
template class POLAR<64>;
template class POLAR<100>;