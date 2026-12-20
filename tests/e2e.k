import std;
import text_gap from "..";

fn main() {
    var g = text_gap::GapBuf { cap: 16, gap_start: 0, gap_end: 16, .. };
    // 01: insert, move gap left, insert in middle, move to end
    assert(text_gap::insert_bytes(g, "ac") == 0);
    assert(text_gap::move_gap(g, 1) == 0 && g.gap_start == 1);
    assert(text_gap::insert_bytes(g, "b") == 0);
    assert(text_gap::move_gap(g, 3) == 0);
    var out: u8[>..] = [];
    text_gap::to_bytes(g, out);
    assert(out[..] == "abc");

    // 02: invalid cursor position rejected
    let rc_bad = text_gap::move_gap(g, 4);
    assert(rc_bad == 1 && text_gap::gap_diagnostic(rc_bad) == "cursor out of range");

    // 03: move back to 0 preserves content
    assert(text_gap::move_gap(g, 0) == 0 && g.gap_start == 0);
    var out2: u8[>..] = [];
    text_gap::to_bytes(g, out2);
    assert(out2[..] == "abc");
    print("E2E OK");
}
