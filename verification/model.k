import std;
import column_rolling from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let vs: i64[4] = [1, 2, 3, 4];
    var idx: i64 = 0;
    for win in 0..4 {
        for mp in 0..4 {
            let exp = win > 0 && mp > 0 && mp <= win;
            var wv:    i64 = 0;
            var wlast: i64 = 0;
            if exp {
                for i in 0..4 {
                    let s = if i - win + 1 < 0 { 0 } else { i - win + 1 };
                    let cnt = i - s + 1;
                    if cnt >= mp {
                        var sm: i64 = 0;
                        for j in s..(i + 1) { sm += vs[j]; }
                        wv += 1;
                        wlast = sm;
                    }
                }
            }
            let r = column_rolling::slide_window(vs[..], 4, win, mp);
            let post = if exp { r.rc == 0 && r.valid_windows == wv && r.last_sum == wlast } else { r.rc > 0 && r.valid_windows == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
