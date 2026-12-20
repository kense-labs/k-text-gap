namespace text_gap_core;
import std;

fn shift_left(buf: u8[64]&, gap_start: i64&, gap_end: i64&, target: i64) {
    while gap_start > target {
        gap_start -= 1;
        gap_end -= 1;
        buf[gap_end] = buf[gap_start];
    }
}

fn shift_right(buf: u8[64]&, gap_start: i64&, gap_end: i64&, target: i64) {
    while gap_start < target {
        buf[gap_start] = buf[gap_end];
        gap_start += 1;
        gap_end += 1;
    }
}
