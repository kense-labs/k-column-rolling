import std;
import column_rolling from "..";

fn main() {
    let vs: i64[4] = [1, 2, 3, 4];
    let r = column_rolling::slide_window(vs[..], 4, 2, 2);
    assert(r.ok && r.valid_windows == 3 && r.last_sum == 7);

    let bad = column_rolling::slide_window(vs[..], 4, 2, 3);
    assert(!bad.ok && bad.rc == 1);
    assert(column_rolling::rolling_diagnostic(bad.rc) == "invalid rolling window size or min_periods");
    print("E2E OK");
}
