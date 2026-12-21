namespace text_gap_core;
import std;

inline fn shift_left(buf: u8[64]&, gap_start: i64&, gap_end: i64&, target: i64) {
    while gap_start > target {
        gap_start -= 1;
        gap_end -= 1;
        buf[(gap_end) & 63] = buf[(gap_start) & 63];
    }
}

inline fn shift_right(buf: u8[64]&, gap_start: i64&, gap_end: i64&, target: i64) {
    while gap_start < target {
        buf[(gap_start) & 63] = buf[(gap_end) & 63];
        gap_start += 1;
        gap_end += 1;
    }
}
