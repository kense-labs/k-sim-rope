namespace sim_rope;

import std;
import .internal.sim_rope_core;

struct RopeSpec {
    segments:    i64 = 4,
    seg_len:     i64 = 10,
    target_dist: i64 = 50,
}

struct RopeState {
    ok:           bool = false,
    rc:           i64  = 0,
    max_len:      i64  = 0,
    clamped_dist: i64  = 0,
    taut:         bool = false,
}

inline fn rope_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_rope_geometry"; }
    if rc == 2 { return "negative_target_distance"; }
    return "unknown_error";
}

inline fn solve_rope(req: RopeSpec&) -> RopeState {
    if req.segments <= 0 || req.seg_len <= 0 {
        return RopeState { ok: false, rc: 1, .. };
    }
    if req.target_dist < 0 {
        return RopeState { ok: false, rc: 2, .. };
    }
    let max_len = sim_rope_core::rope_max_len(req.segments, req.seg_len);
    let clamped = if req.target_dist > max_len { max_len } else { req.target_dist };
    return RopeState { ok: true, rc: 0, max_len: max_len, clamped_dist: clamped, taut: req.target_dist >= max_len };
}
