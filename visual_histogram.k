namespace visual_histogram;

import std;
import .internal.visual_histogram_core;

struct BinHit {
    ok:        bool = false,
    rc:        i64  = 0,
    bin_index: i64  = -1,
}

inline fn histogram_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_histogram_bins"; }
    if rc == 2 { return "sample_out_of_domain"; }
    return "unknown_error";
}

inline fn count_bins(val: i64, min_v: i64, max_v: i64, bins: i64) -> BinHit {
    if bins <= 0 || max_v <= min_v {
        return BinHit { ok: false, rc: 1, .. };
    }
    if !visual_histogram_core::in_bounds(val, min_v, max_v) {
        return BinHit { ok: false, rc: 2, .. };
    }
    if val == max_v { return BinHit { ok: true, rc: 0, bin_index: bins - 1 }; }
    let idx = ((val - min_v) * bins) / (max_v - min_v);
    return BinHit { ok: true, rc: 0, bin_index: idx };
}
