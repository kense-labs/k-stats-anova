namespace stats_anova;

import std;
import .internal.stats_anova_core;

struct AnovaResult {
    ok:         bool = false,
    rc:         i64  = 0,
    df_between: i64  = 0,
    df_within:  i64  = 0,
    ssb:        f64  = 0.0,
    ssw:        f64  = 0.0,
    f_stat:     f64  = 0.0,
}

inline fn anova_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "need non-empty groups with total samples > 3"; }
    return "zero within-group sum of squares";
}

inline fn compare_groups(g1: const f64[:], g2: const f64[:], g3: const f64[:]) -> AnovaResult {
    let n1 = g1.len;
    let n2 = g2.len;
    let n3 = g3.len;
    let total = n1 + n2 + n3;
    if n1 < 1 || n2 < 1 || n3 < 1 || total <= 3 {
        return AnovaResult { ok: false, rc: 1, .. };
    }
    let m1 = stats_anova_core::group_mean(g1);
    let m2 = stats_anova_core::group_mean(g2);
    let m3 = stats_anova_core::group_mean(g3);
    let grand = ((n1 * 1.0) * m1 + (n2 * 1.0) * m2 + (n3 * 1.0) * m3) / (total * 1.0);
    let ssb = (n1 * 1.0) * (m1 - grand) * (m1 - grand)
            + (n2 * 1.0) * (m2 - grand) * (m2 - grand)
            + (n3 * 1.0) * (m3 - grand) * (m3 - grand);
    let ssw = stats_anova_core::group_ssw(g1, m1) + stats_anova_core::group_ssw(g2, m2) + stats_anova_core::group_ssw(g3, m3);
    if ssw <= 1.0e-14 {
        return AnovaResult { ok: false, rc: 2, df_between: 2, df_within: total - 3, ssb: ssb, ssw: 0.0, f_stat: 0.0 };
    }
    let msb = ssb / 2.0;
    let msw = ssw / ((total - 3) * 1.0);
    return AnovaResult { ok: true, rc: 0, df_between: 2, df_within: total - 3, ssb: ssb, ssw: ssw, f_stat: msb / msw };
}
