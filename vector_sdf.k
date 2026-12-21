namespace vector_sdf;

import std;
import .internal.vector_sdf_core;

struct SdfSpec {
    px:     i64 = 0,
    py:     i64 = 0,
    half_w: i64 = 10,
    half_h: i64 = 10,
    spread: i64 = 8,
}

struct SdfResult {
    ok:          bool = false,
    rc:          i64  = 0,
    signed_dist: i64  = 0,
    alpha_8bit:  i64  = 0,
    inside:      bool = false,
}

inline fn sdf_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_glyph_extents"; }
    if rc == 2 { return "invalid_sdf_spread"; }
    return "unknown_error";
}

inline fn glyph_distance(req: SdfSpec&) -> SdfResult {
    if req.half_w <= 0 || req.half_h <= 0 {
        return SdfResult { ok: false, rc: 1, .. };
    }
    if req.spread <= 0 || req.spread > 64 {
        return SdfResult { ok: false, rc: 2, .. };
    }
    let sd = vector_sdf_core::box_sdf(req.px, req.py, req.half_w, req.half_h);
    let a = vector_sdf_core::sdf_to_alpha(sd, req.spread);
    return SdfResult { ok: true, rc: 0, signed_dist: sd, alpha_8bit: a, inside: sd <= 0 };
}
