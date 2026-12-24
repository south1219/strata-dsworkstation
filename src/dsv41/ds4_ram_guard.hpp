// Strata. src/dsv41/ds4_ram_guard.hpp - RAM headroom for the automatic DeepSeek expert memory paths.
//
// H_RAM is one quarter of the PC's total physical RAM.  It is the RAM the automatic paths leave
// available for the operating system, the owner's programs, the page cache's working set and the
// engine's other buffers.  This is deliberately a simple fraction of the installed physical total,
// not the effective/cgroup amount.  Header only, no GPU code (tests/dsv41/experts_rule_test.cpp).
#pragma once

#include <cstdint>

namespace strata::ds4 {

inline constexpr unsigned kRamGuardDivisor = 4;

inline uint64_t ram_guard_bytes(uint64_t total_physical_ram_bytes) {
    return total_physical_ram_bytes / kRamGuardDivisor;
}

// What an automatic RAM allocation may add without taking the machine below H_RAM.
inline uint64_t ram_room_bytes(uint64_t ram_avail, uint64_t ram_guard) {
    if (ram_avail == ~uint64_t{0} || ram_avail <= ram_guard) return 0;
    return ram_avail - ram_guard;
}

// Whole ExpertStore chunks to release so that RAM is back at H_RAM (0 if it is already there).
inline uint64_t ram_reclaim_chunks(uint64_t ram_avail, uint64_t ram_guard, uint64_t chunk_bytes) {
    if (ram_avail == ~uint64_t{0} || ram_avail >= ram_guard || chunk_bytes == 0) return 0;
    return (ram_guard - ram_avail + chunk_bytes - 1) / chunk_bytes;
}

}  // namespace strata::ds4
