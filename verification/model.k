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
    var g2 = text_gap::GapBuf { cap: 12, gap_start: 0, gap_end: 12, .. };
    let _ = text_gap::insert_bytes(g2, "abcdef");
    let _ = text_gap::move_gap(g2, 3);
    let r1 = text_gap::delete_before(g2, 1);
    let r2 = text_gap::delete_after(g2, 2);
    var out2: u8[>..] = [];
    text_gap::to_bytes(g2, out2);
    law(k, true, r1 == 0 && r2 == 0, out2[..] == "abf" && text_gap::byte_at(g2, 2) == 102 && text_gap::cursor_pos(g2) == 2 && text_gap::free_space(g2) == 9); k += 1;
    text_gap::clear_gap(g2);
    law(k, true, text_gap::text_len(g2) == 0, text_gap::free_space(g2) == 12); k += 1;
}
