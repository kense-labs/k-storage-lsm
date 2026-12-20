import std;
import storage_lsm from "..";

fn main() {
    var lsm = storage_lsm::LsmLevels { state: [0, 1, 1], val: [0, 200, 100] };
    let r1 = storage_lsm::lookup_level(lsm, 2);
    assert(r1.ok && r1.level == 1 && r1.value == 200);

    var del_lsm = storage_lsm::LsmLevels { state: [2, 1, 1], val: [0, 200, 100] };
    let r2 = storage_lsm::lookup_level(del_lsm, 2);
    assert(!r2.ok && r2.rc == 2 && r2.level == 0);
    assert(storage_lsm::lsm_diagnostic(r2.rc) == "key not found or shadowed by tombstone");
    print("E2E OK");
}
