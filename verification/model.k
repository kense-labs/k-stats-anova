import std;
import math;
import stats_anova from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for extra in 0..3 {
        for spread in 0..2 {
            for shift in 0..2 {
                var g1: f64[>..] = [1.0];
                if extra >= 1 { g1.push(if spread == 1 { 3.0 } else { 1.0 }); }
                var g2: f64[>..] = [1.0 + (shift * 4) * 1.0];
                if extra >= 2 { g2.push((1.0 + (shift * 4) * 1.0) + (if spread == 1 { 2.0 } else { 0.0 })); }
                let g3 = [1.0 + (shift * 8) * 1.0];
                let res = stats_anova::compare_groups(g1[..], g2[..], g3[..]);
                let total = g1.len + g2.len + g3.len;
                let exp = total > 3 && spread == 1;
                let post = if exp {
                    res.rc == 0 && res.df_between == 2 && res.df_within == total - 3 && res.f_stat >= 0.0 && res.ssw > 0.0
                } else {
                    res.rc > 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
