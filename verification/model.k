import std;
import io_align from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let aligns: i64[8] = [0, 1, 2, 3, 4, 6, 8, 12];
    for ai in 8 {
        let a = aligns[ai];
        let want = a == 1 || a == 2 || a == 4 || a == 8;
        for init_len in 0..9 {
            var buf: u8[>..] = [];
            for i in init_len { buf.push(65); }
            var added: i64 = -1;
            let rc = io_align::pad_to(buf, a, 95, added);
            var ok = true;
            if want {
                if rc != 0 || added < 0 || added >= a || buf.len != init_len + added || (buf.len % a) != 0 { ok = false; }
                for j in added {
                    if buf[init_len + j] != 95 { ok = false; }
                }
            } else {
                if rc == 0 || added != 0 || buf.len != init_len { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
    for v in 0..10 {
        var up: i64 = 0;
        var dn: i64 = 0;
        var pd: i64 = 0;
        let r1 = io_align::align_up(v, 4, up);
        let r2 = io_align::align_down(v, 4, dn);
        let r3 = io_align::padding_for(v, 4, pd);
        var lay = io_align::Layout { .. };
        var off: i64 = 0;
        var tot: i64 = 0;
        let r4 = io_align::place_field(lay, v, 4, off);
        let r5 = io_align::finish_layout(lay, tot);
        let ok = r1 == 0 && r2 == 0 && r3 == 0 && r4 == 0 && r5 == 0
            && up == v + pd && dn <= v && up >= v && io_align::is_aligned(up, 4)
            && io_align::is_aligned(dn, 4) && tot == up;
        law(k, true, ok, ok);
        k += 1;
    }
}
