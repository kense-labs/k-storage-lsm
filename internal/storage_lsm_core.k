namespace storage_lsm_core;

import std;

// state: 0=absent, 1=value, 2=tombstone
inline fn valid_state(st: i64) -> bool {
    return st >= 0 && st <= 2;
}
