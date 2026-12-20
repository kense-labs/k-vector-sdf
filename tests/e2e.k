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
    print("E2E OK");
}
