namespace io_align_core;
import std;

inline fn is_pow2(a: i64) -> bool {
    return a >= 1 && a <= 4096 && (a & (a - 1)) == 0;
}

inline fn align_up_unchecked(n: i64, a: i64) -> i64 {
    let rem = n & (a - 1);
    if rem == 0 { return n; }
    return n + (a - rem);
}
