namespace text_gap;
import std;
import .internal.text_gap_core;

struct GapBuf {
    cap:       i64    = 64,
    gap_start: i64    = 0,
    gap_end:   i64    = 64,
    buf:       u8[64] = [0; 64],
}

inline fn gap_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "cursor out of range"; }
    return "gap buffer full";
}

inline fn text_len(g: GapBuf) -> i64 {
    return g.cap - (g.gap_end - g.gap_start);
}

inline fn move_gap(g: GapBuf&, pos: i64) -> i64 {
    let logical_len = text_len(g);
    if g.cap < 1 || g.cap > 64 || g.gap_start < 0 || g.gap_end < g.gap_start || g.gap_end > g.cap {
        return 1;
    }
    if pos < 0 || pos > logical_len {
        return 1;
    }
    if pos < g.gap_start {
        text_gap_core::shift_left(g.buf, g.gap_start, g.gap_end, pos);
    } else if pos > g.gap_start {
        text_gap_core::shift_right(g.buf, g.gap_start, g.gap_end, pos);
    }
    return 0;
}

inline fn insert_bytes(g: GapBuf&, s: const u8[:]) -> i64 {
    let free = g.gap_end - g.gap_start;
    if s.len > free { return 2; }
    for i in s.len {
        g.buf[(g.gap_start) & 63] = s[i];
        g.gap_start += 1;
    }
    return 0;
}

inline fn to_bytes(g: GapBuf, out: u8[>..]&) {
    for i in g.gap_start { out.push(g.buf[(i) & 63]); }
    for i in g.gap_end..g.cap { out.push(g.buf[(i) & 63]); }
}
