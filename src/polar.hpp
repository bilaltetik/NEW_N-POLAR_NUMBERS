#ifndef POLAR_HPP
#define POLAR_HPP

#include <cstdint>
#include <cstddef>

template <size_t N>
class POLAR {
private:
    uint64_t data;

    static constexpr size_t compute_sign_bits() {
        if (N <= 1) return 1;
        size_t bits = 0;
        size_t temp = N - 1;
        while (temp > 0) {
            bits++;
            temp >>= 1;
        }
        return bits;
    }

    uint64_t get_sign() const {
        constexpr size_t s_bits = compute_sign_bits();
        return data >> (64 - s_bits);
    }

    double get_magnitude() const {
        constexpr size_t s_bits = compute_sign_bits();
        constexpr size_t rem_bits = 64 - s_bits;
        uint64_t mask = (1ULL << rem_bits) - 1;
        uint64_t raw_mantissa_exp = (data & mask) << (64 - rem_bits);
        
        union {
            uint64_t u;
            double d;
        } converter;
        converter.u = raw_mantissa_exp;
        return converter.d;
    }

    static POLAR from_raw(uint64_t s_val, double mag) {
        POLAR p;
        constexpr size_t s_bits = compute_sign_bits();
        constexpr size_t rem_bits = 64 - s_bits;

        uint64_t sign_masked = s_val & ((1ULL << s_bits) - 1);
        
        union {
            double d;
            uint64_t u;
        } converter;
        converter.d = mag;
        uint64_t data_shifted = converter.u >> (64 - rem_bits);

        p.data = (sign_masked << rem_bits) | data_shifted;
        return p;
    }

    POLAR() : data(0) {}

public:
    POLAR(double value, uint64_t sign_val);

    uint64_t getData() const;
    uint64_t getSign() const;
    double getMagnitude() const;

    double to_unsigned_double() const;
    explicit operator double() const;

    void display() const;

    // Operatör İmzaları (+, +=, *, *=, /, /=)
    POLAR& operator+=(const POLAR& other);
    POLAR operator+(const POLAR& other) const;

    POLAR& operator*=(const POLAR& other);
    POLAR operator*(const POLAR& other) const;

    POLAR& operator/=(const POLAR& other);
    POLAR operator/(const POLAR& other) const;

    // Pow ve Inv fonksiyon imzaları
    POLAR pow(double exponent) const;
    POLAR inv() const;

    POLAR pow(const POLAR& exponent) const;

    POLAR powButPolarOfBaseIsFirstPolar(const POLAR<N>& exponent) const;

    POLAR exp() const;
};

#endif // POLAR_HPP
