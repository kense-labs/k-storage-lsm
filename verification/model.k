import std;
import storage_lsm from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for s0 in 0..3 {
        for s1 in 0..3 {
            for s2 in 0..3 {
                var lsm = storage_lsm::LsmLevels { state: [s0, s1, s2], val: [10, 20, 30] };
                var exp = false;
                var wlv: i64 = -1;
                var wv:  i64 = 0;
                if s0 == 1 { exp = true; wlv = 0; wv = 10; }
                else if s0 == 0 && s1 == 1 { exp = true; wlv = 1; wv = 20; }
                else if s0 == 0 && s1 == 0 && s2 == 1 { exp = true; wlv = 2; wv = 30; }
                let r = storage_lsm::lookup_level(lsm, 2);
                let post = if exp { r.rc == 0 && r.level == wlv && r.value == wv } else { r.rc > 0 && r.value == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
