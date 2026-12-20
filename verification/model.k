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
}
