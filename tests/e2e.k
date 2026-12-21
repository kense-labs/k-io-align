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
    assert(io_align::place_field(lay, 1, 1, off) == 0 && off == 8);
    var total: i64 = 0;
    assert(io_align::finish_layout(lay, total) == 0 && total == 12 && lay.size == 12);

    // 04: align_up, align_down, is_aligned, padding_for
    var v: i64 = 0;
    assert(io_align::align_up(5, 4, v) == 0 && v == 8);
    assert(io_align::align_down(7, 4, v) == 0 && v == 4);
    assert(io_align::padding_for(5, 4, v) == 0 && v == 3);
    assert(io_align::is_aligned(8, 4) && !io_align::is_aligned(5, 4) && !io_align::is_aligned(8, 3));
    assert(io_align::align_up(-1, 4, v) == 1 && io_align::align_down(5, 3, v) == 1);
    print("E2E OK");
}
