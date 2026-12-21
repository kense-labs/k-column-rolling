namespace column_rolling_core;

import std;

inline fn window_start(i: i64, win: i64) -> i64 {
    let s = i - win + 1;
    return if s < 0 { 0 } else { s };
}
