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
    // edge coverage
    let e_lvl = storage_lsm::lookup_level(lsm, 3);
    assert(!e_lvl.ok && e_lvl.rc == 1 && storage_lsm::lsm_diagnostic(e_lvl.rc) == "invalid level entry state");
    var bad_st = storage_lsm::LsmLevels { state: [9, 0, 0], val: [0, 0, 0] };
    let e_st = storage_lsm::lookup_level(bad_st, 2);
    assert(!e_st.ok && e_st.rc == 1);
    var empty_lsm = storage_lsm::LsmLevels { state: [0, 0, 0], val: [0, 0, 0] };
    let e_miss = storage_lsm::lookup_level(empty_lsm, 2);
    assert(!e_miss.ok && e_miss.rc == 2 && e_miss.level == -1);
    print("E2E OK");
}
