#include "math.h"

#ifndef LOCAL

float fabsf(float x) {
    return x < 0.0f ? -x : x;
}

float sqrtf(float x) {
    if (x <= 0.0f) return 0.0f;

    float guess = x;
    if (guess > 1.0f) guess = guess * 0.5f;

    for (int i = 0; i < 30; i++) {
        guess = 0.5f * (guess + x / guess);
    }
    return guess;
}

float expf(float x) {
    if (x > 88.0f) return 3.4028235e+38f;
    if (x < -88.0f) return 0.0f;

    float ln2 = 0.6931471805599453f;
    float inv_ln2 = 1.4426950408889634f;

    float kf = x * inv_ln2;
    int k = (int)(kf + (kf > 0.0f ? 0.5f : -0.5f));
    float r = x - k * ln2;

    float term = 1.0f;
    float sum = 1.0f;
    for (int i = 1; i <= 12; i++) {
        term *= r / i;
        sum += term;
    }

    float pow2 = 1.0f;
    if (k > 0) {
        for (int i = 0; i < k; i++) pow2 *= 2.0f;
    } else {
        for (int i = 0; i < -k; i++) pow2 *= 0.5f;
    }

    return sum * pow2;
}

static float fmodf_pi(float x) {
    float pi = 3.14159265358979323846f;
    float two_pi = 6.28318530717958647692f;

    if (x > two_pi || x < -two_pi) {
        int n = (int)(x / two_pi);
        x -= n * two_pi;
    }
    if (x > pi) x -= two_pi;
    if (x < -pi) x += two_pi;
    return x;
}

float sinf(float x) {
    x = fmodf_pi(x);

    float x2 = x * x;
    float term = x;
    float sum = x;
    for (int i = 1; i <= 8; i++) {
        term *= -x2 / ((2 * i) * (2 * i + 1));
        sum += term;
    }
    return sum;
}

float cosf(float x) {
    x = fmodf_pi(x);

    float x2 = x * x;
    float term = 1.0f;
    float sum = 1.0f;
    for (int i = 1; i <= 8; i++) {
        term *= -x2 / ((2 * i - 1) * (2 * i));
        sum += term;
    }
    return sum;
}

static float logf_internal(float x) {
    if (x <= 0.0f) return -3.4028235e+38f;

    float ln2 = 0.6931471805599453f;
    int e = 0;
    float m = x;
    while (m >= 2.0f) { m *= 0.5f; e++; }
    while (m < 1.0f) { m *= 2.0f; e--; }

    float t = m - 1.0f;
    float t_pow = t;
    float sum = 0.0f;
    for (int i = 1; i <= 20; i++) {
        if (i % 2 == 1)
            sum += t_pow / i;
        else
            sum -= t_pow / i;
        t_pow *= t;
    }

    return sum + e * ln2;
}

float powf(float base, float exp) {
    if (exp == 0.0f) return 1.0f;
    if (base == 0.0f) return 0.0f;
    if (base == 1.0f) return 1.0f;

    int exp_int = (int)exp;
    if ((float)exp_int == exp && exp_int > 0 && exp_int <= 32) {
        float result = 1.0f;
        float b = base;
        int e = exp_int;
        while (e > 0) {
            if (e & 1) result *= b;
            b *= b;
            e >>= 1;
        }
        return result;
    }

    return expf(exp * logf_internal(base));
}

#endif
