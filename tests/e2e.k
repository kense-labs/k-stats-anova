import std;
import math;
import stats_anova from "..";

fn main() {
    let g1 = [1.0, 3.0];
    let g2 = [5.0, 7.0];
    let g3 = [9.0, 11.0];
    let r = stats_anova::compare_groups(g1[..], g2[..], g3[..]);
    assert(r.ok && r.df_between == 2 && r.df_within == 3 && abs(r.ssb - 64.0) < 1.0e-12 && abs(r.ssw - 6.0) < 1.0e-12 && abs(r.f_stat - 16.0) < 1.0e-12);

    let flat = [2.0, 2.0];
    let bad = stats_anova::compare_groups(flat[..], flat[..], flat[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(stats_anova::anova_diagnostic(bad.rc) == "zero within-group sum of squares");

    let s1 = [1.0, 3.0];
    let s2 = [2.0];
    let s3 = [4.0];
    let r2 = stats_anova::compare_groups(s1[..], s2[..], s3[..]);
    assert(r2.ok && r2.df_within == 1);
    print("E2E OK");
}
