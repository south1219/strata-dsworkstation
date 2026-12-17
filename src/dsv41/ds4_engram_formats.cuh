#pragma once

#include <cuda_fp16.h>

#include <cstdint>

namespace strata::ds4 {

// One value of the ggml Q5_K block (256 values, 176 bytes: d F16, dmin F16, scales[12], qh[32], qs[128]).
// The formula and the 6-bit scale/min packing follow ggml's dequantize_row_q5_K: d*sc*q - dmin*m.
constexpr int kQ5kBytes = 176;
constexpr int kQ8_0Bytes = 34;

__device__ __forceinline__ float engram_half(const uint8_t* p) {
    return __half2float(__ushort_as_half((unsigned short) (p[0] | (p[1] << 8))));
}

__device__ __forceinline__ void engram_q5k_scale(const uint8_t* s, int j, int& sc, int& mn) {
    if (j < 4) {
        sc = s[j] & 63;
        mn = s[j + 4] & 63;
    } else {
        sc = (s[j + 4] & 0x0f) | ((s[j - 4] >> 6) << 4);
        mn = (s[j + 4] >> 4) | ((s[j] >> 6) << 4);
    }
}

__device__ __forceinline__ float q5k_value(const uint8_t* __restrict__ b, int e) {
    const int j = e >> 6;             // one of the four 64-value groups
    const int p = e & 63;
    const int half = p >> 5;          // low or high nibble / qh bit
    const int l = p & 31;
    int sc, mn;
    engram_q5k_scale(b + 4, 2 * j + half, sc, mn);
    const uint8_t qs = b[48 + 32 * j + l];
    const int nib = half ? (qs >> 4) : (qs & 0x0f);
    const int qbit = (b[16 + l] >> (2 * j + half)) & 1;
    const int q = nib + (qbit << 4);
    const float d = engram_half(b);
    const float dm = engram_half(b + 2);
    return __fsub_rn(__fmul_rn(__fmul_rn(d, (float) sc), (float) q), __fmul_rn(dm, (float) mn));
}

__device__ __forceinline__ float q8_0_value(const uint8_t* __restrict__ b, int e) {
    const float d = engram_half(b);
    return __fmul_rn(d, (float) ((const int8_t*) b)[2 + (e & 31)]);
}

__device__ __forceinline__ float engram_bf16_value(const uint8_t* __restrict__ b, int e) {
    const uint16_t h = (uint16_t) b[2 * e] | ((uint16_t) b[2 * e + 1] << 8);
    return __uint_as_float((uint32_t) h << 16);
}

}  // namespace strata::ds4
