import std;
import io_align from "..";

fn main() {
    // 01: pad buffer to 8-byte boundary
    var buf: u8[>..] = [];
    buf.append("abc");
    var added: i64 = 0;
    assert(io_align::pad_to(buf, 8, 0, added) == 0 && added == 5 && buf.len == 8);
    // already aligned adds 0
    assert(io_align::pad_to(buf, 8, 0, added) == 0 && added == 0 && buf.len == 8);

    // 02: non-power-of-two diagnostic
    let rc_bad = io_align::pad_to(buf, 6, 0, added);
    assert(rc_bad == 1 && added == 0 && io_align::align_diagnostic(rc_bad) == "alignment must be power of two in 1..4096");

    // 03: struct field layout progression
    var lay = io_align::Layout { .. };
    var off: i64 = 0;
    assert(io_align::place_field(lay, 1, 1, off) == 0 && off == 0);
    assert(io_align::place_field(lay, 4, 4, off) == 0 && off == 4 && lay.size == 8 && lay.max_align == 4);
    print("E2E OK");
}
