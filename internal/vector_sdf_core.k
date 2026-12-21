namespace vector_sdf_core;

import std;

inline fn box_sdf(px: i64, py: i64, hw: i64, hh: i64) -> i64 {
    let dx = abs(px) - hw;
    let dy = abs(py) - hh;
    if dx > 0 && dy > 0 {
        return dx + dy;
    }
    return max(dx, dy);
}

inline fn sdf_to_alpha(sd: i64, spread: i64) -> i64 {
    let raw = 128 - (sd * 128) / spread;
    if raw < 0 { return 0; }
    if raw > 255 { return 255; }
    return raw;
}
