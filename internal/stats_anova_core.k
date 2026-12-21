namespace stats_anova_core;

import std;

inline fn group_mean(xs: const f64[:]) -> f64 {
    var s = 0.0;
    for i in 0..xs.len { s += xs[i]; }
    return s / (xs.len * 1.0);
}

inline fn group_ssw(xs: const f64[:], m: f64) -> f64 {
    var s = 0.0;
    for i in 0..xs.len { let d = xs[i] - m; s += d * d; }
    return s;
}
