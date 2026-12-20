namespace io_align;
import std;
import .internal.core;

struct Layout {
    size:      i64 = 0,
    max_align: i64 = 1,
}

fn align_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "alignment must be power of two in 1..4096";
}

fn pad_to(buf: u8[>..]&, align: i64, fill: u8, added: i64&) -> i64 {
    added = 0;
    if !core::is_pow2(align) {
        return 1;
    }
    let target = core::align_up_unchecked(buf.len, align);
    let pad_bytes = target - buf.len;
    for i in pad_bytes {
        buf.push(fill);
    }
    added = pad_bytes;
    return 0;
}

fn place_field(lay: Layout&, field_size: i64, field_align: i64, offset: i64&) -> i64 {
    offset = 0;
    if !core::is_pow2(field_align) || field_size < 0 { return 1; }
    let aligned = core::align_up_unchecked(lay.size, field_align);
    offset = aligned;
    lay.size = aligned + field_size;
    if field_align > lay.max_align { lay.max_align = field_align; }
    return 0;
}
