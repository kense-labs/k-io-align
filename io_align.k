namespace io_align;
import std;
import .internal.io_align_core;

struct Layout {
    size:      i64 = 0,
    max_align: i64 = 1,
}

inline fn align_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "alignment must be power of two in 1..4096";
}

inline fn pad_to(buf: u8[>..]&, align: i64, fill: u8, added: i64&) -> i64 {
    added = 0;
    if !io_align_core::is_pow2(align) {
        return 1;
    }
    let target = io_align_core::align_up_unchecked(buf.len, align);
    let pad_bytes = target - buf.len;
    if pad_bytes > 0 {
        buf.resize(target, fill);
    }
    added = pad_bytes;
    return 0;
}

inline fn place_field(lay: Layout&, field_size: i64, field_align: i64, offset: i64&) -> i64 {
    offset = 0;
    if !io_align_core::is_pow2(field_align) || field_size < 0 { return 1; }
    let aligned = io_align_core::align_up_unchecked(lay.size, field_align);
    offset = aligned;
    lay.size = aligned + field_size;
    if field_align > lay.max_align { lay.max_align = field_align; }
    return 0;
}

inline fn align_up(val: i64, align: i64, out: i64&) -> i64 {
    out = 0;
    if val < 0 || !io_align_core::is_pow2(align) { return 1; }
    out = io_align_core::align_up_unchecked(val, align);
    return 0;
}

inline fn align_down(val: i64, align: i64, out: i64&) -> i64 {
    out = 0;
    if val < 0 || !io_align_core::is_pow2(align) { return 1; }
    out = val & ~(align - 1);
    return 0;
}

inline fn is_aligned(val: i64, align: i64) -> bool {
    if val < 0 || !io_align_core::is_pow2(align) { return false; }
    return (val & (align - 1)) == 0;
}

inline fn padding_for(val: i64, align: i64, out: i64&) -> i64 {
    out = 0;
    if val < 0 || !io_align_core::is_pow2(align) { return 1; }
    out = io_align_core::align_up_unchecked(val, align) - val;
    return 0;
}

inline fn finish_layout(lay: Layout&, total_size: i64&) -> i64 {
    total_size = 0;
    if lay.size < 0 || !io_align_core::is_pow2(lay.max_align) { return 1; }
    let aligned = io_align_core::align_up_unchecked(lay.size, lay.max_align);
    lay.size = aligned;
    total_size = aligned;
    return 0;
}
