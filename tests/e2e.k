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

    // 04: invalid buffer state & gap buffer full
    var bad_g = text_gap::GapBuf { cap: 0, gap_start: 0, gap_end: 0, .. };
    assert(text_gap::move_gap(bad_g, 0) == 1);
    var full_g = text_gap::GapBuf { cap: 4, gap_start: 0, gap_end: 4, .. };
    let rc_full = text_gap::insert_bytes(full_g, "12345");
    assert(rc_full == 2 && text_gap::gap_diagnostic(rc_full) == "gap buffer full");
    assert(text_gap::gap_diagnostic(0) == "ok");
    var g2 = text_gap::GapBuf { cap: 16, gap_start: 0, gap_end: 16, .. };
    assert(text_gap::insert_bytes(g2, "abcdef") == 0);
    assert(text_gap::move_gap(g2, 3) == 0 && text_gap::cursor_pos(g2) == 3 && text_gap::free_space(g2) == 10);
    assert(text_gap::byte_at(g2, 2) == 99 && text_gap::byte_at(g2, 3) == 100 && text_gap::byte_at(g2, 6) == -1);
    assert(text_gap::delete_before(g2, 1) == 0 && text_gap::delete_after(g2, 2) == 0);
    var out3: u8[>..] = [];
    text_gap::to_bytes(g2, out3);
    assert(out3[..] == "abf" && text_gap::text_len(g2) == 3);
    text_gap::clear_gap(g2);
    assert(text_gap::text_len(g2) == 0 && text_gap::free_space(g2) == 16);
    print("E2E OK");
}
