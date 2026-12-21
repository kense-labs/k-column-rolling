namespace column_rolling;

import std;
import .internal.column_rolling_core;

struct RollingReport {
    ok:            bool = false,
    rc:            i64  = 0,
    valid_windows: i64  = 0,
    last_sum:      i64  = 0,
}

inline fn rolling_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid rolling window size or min_periods";
}

inline fn slide_window(vals: const i64[:], n: i64, win: i64, min_periods: i64) -> RollingReport {
    if n <= 0 || n > vals.len || win <= 0 || min_periods <= 0 || min_periods > win {
        return RollingReport { ok: false, rc: 1, valid_windows: 0, last_sum: 0 };
    }
    var valid_w: i64 = 0;
    var last_s:  i64 = 0;
    for i in 0..n {
        let s = column_rolling_core::window_start(i, win);
        let count = i - s + 1;
        if count >= min_periods {
            var sum: i64 = 0;
            for j in s..(i + 1) { sum += vals[j]; }
            valid_w += 1;
            last_s = sum;
        }
    }
    return RollingReport { ok: true, rc: 0, valid_windows: valid_w, last_sum: last_s };
}
