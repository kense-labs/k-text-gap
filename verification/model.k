import std;
import text_gap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let seed: const u8[:] = "kense!";
    for start_pos in 0..7 {
        for target in -1..8 {
            var g = text_gap::GapBuf { cap: 12, gap_start: 0, gap_end: 12, .. };
            let _ = text_gap::insert_bytes(g, seed);
            let _ = text_gap::move_gap(g, start_pos);
            let want = target >= 0 && target <= 6;
            let rc = text_gap::move_gap(g, target);
            var out: u8[>..] = [];
            text_gap::to_bytes(g, out);
            var ok = out[..] == seed && text_gap::text_len(g) == 6;
            if want {
                if rc != 0 || g.gap_start != target { ok = false; }
            } else {
                if rc == 0 || g.gap_start != start_pos { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
}
