import std;
import vector_sdf from "..";

fn main() {
    var s = vector_sdf::SdfSpec { px: 0, py: 0, half_w: 10, half_h: 10, spread: 8 };
    let r = vector_sdf::glyph_distance(s);
    assert(r.ok && r.signed_dist == -10 && r.inside && r.alpha_8bit == 255);

    var bad = vector_sdf::SdfSpec { px: 0, py: 0, half_w: 10, half_h: 10, spread: 0 };
    let e = vector_sdf::glyph_distance(bad);
    assert(!e.ok && e.rc == 2);
    assert(vector_sdf::sdf_diagnostic(e.rc) == "invalid_sdf_spread");

    var edge = vector_sdf::SdfSpec { px: 10, py: 0, half_w: 10, half_h: 10, spread: 8 };
    let r2 = vector_sdf::glyph_distance(edge);
    assert(r2.ok && r2.signed_dist == 0 && r2.alpha_8bit == 128);
    assert(vector_sdf::sdf_diagnostic(0) == "ok");
    assert(vector_sdf::sdf_diagnostic(1) == "invalid_glyph_extents");
    assert(vector_sdf::sdf_diagnostic(2) == "invalid_sdf_spread");
    assert(vector_sdf::sdf_diagnostic(99) == "unknown_error");
    var cov_s_1 = vector_sdf::SdfSpec { px: 0, py: 0, half_w: 0, half_h: 10, spread: 8 };
    let cov_r_1 = vector_sdf::glyph_distance(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_cor = vector_sdf::SdfSpec { px: 15, py: 14, half_w: 10, half_h: 10, spread: 8 };
    let cov_rc = vector_sdf::glyph_distance(cov_cor);
    assert(cov_rc.ok && cov_rc.signed_dist == 9 && !cov_rc.inside);
    print("E2E OK");
}
