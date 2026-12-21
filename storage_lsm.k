namespace storage_lsm;

import std;
import .internal.storage_lsm_core;

struct LsmLevels {
    state: i64[3] = [0; 3],
    val:   i64[3] = [0; 3],
}

struct LsmLookup {
    ok:    bool = false,
    rc:    i64  = 0,
    level: i64  = -1,
    value: i64  = 0,
}

inline fn lsm_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid level entry state"; }
    return "key not found or shadowed by tombstone";
}

inline fn lookup_level(lsm: LsmLevels&, max_level: i64) -> LsmLookup {
    if max_level < 0 || max_level >= 3 {
        return LsmLookup { ok: false, rc: 1, level: -1, value: 0 };
    }
    for lv in 0..(max_level + 1) {
        let st = lsm.state[lv];
        if !storage_lsm_core::valid_state(st) {
            return LsmLookup { ok: false, rc: 1, level: -1, value: 0 };
        }
        if st == 1 {
            return LsmLookup { ok: true, rc: 0, level: lv, value: lsm.val[lv] };
        }
        if st == 2 { return LsmLookup { ok: false, rc: 2, level: lv, value: 0 }; }
    }
    return LsmLookup { ok: false, rc: 2, level: -1, value: 0 };
}
