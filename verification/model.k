import std;
import sim_rope from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let segs: i64[2] = [0, 4];
    let ds:   i64[4] = [-5, 20, 40, 60];
    for si in 0..2 {
        for di in 0..4 {
            let sg = segs[si];
            let td = ds[di];
            var rp = sim_rope::RopeSpec { segments: sg, seg_len: 10, target_dist: td };
            let res = sim_rope::solve_rope(rp);
            let exp = (sg > 0) && (td >= 0);
            let post = if exp {
                res.rc == 0 && res.clamped_dist <= 40 && res.taut == (td >= 40)
            } else {
                res.rc > 0 && res.clamped_dist == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
