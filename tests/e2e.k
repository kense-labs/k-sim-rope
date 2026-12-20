import std;
import sim_rope from "..";

fn main() {
    var rp = sim_rope::RopeSpec { segments: 4, seg_len: 10, target_dist: 55 };
    let r = sim_rope::solve_rope(rp);
    assert(r.ok && r.max_len == 40 && r.clamped_dist == 40 && r.taut);

    var bad = sim_rope::RopeSpec { segments: 0, seg_len: 10, target_dist: 20 };
    let e = sim_rope::solve_rope(bad);
    assert(!e.ok && e.rc == 1);
    assert(sim_rope::rope_diagnostic(e.rc) == "invalid_rope_geometry");
    print("E2E OK");
}
