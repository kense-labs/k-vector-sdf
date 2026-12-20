import std;
import vector_sdf from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let pxs: i64[3] = [0, 10, 20];
    let sps: i64[2] = [0, 8];
    for pi in 0..3 {
        for si in 0..2 {
            for hw_ok in 0..2 {
                let hw: i64 = if hw_ok == 1 { 10 } else { 0 };
                let sp = sps[si];
                var s = vector_sdf::SdfSpec { px: pxs[pi], py: 0, half_w: hw, half_h: 10, spread: sp };
                let res = vector_sdf::glyph_distance(s);
                let exp = (hw_ok == 1) && (sp > 0);
                let post = if exp {
                    res.rc == 0 && res.alpha_8bit >= 0 && res.alpha_8bit <= 255 && res.inside == (pxs[pi] <= 10)
                } else {
                    res.rc > 0 && res.alpha_8bit == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
