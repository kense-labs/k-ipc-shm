namespace ipc_shm_core;

import std;

inline fn advance(pos: i64, cap: i64) -> i64 {
    let nxt = pos + 1;
    return if nxt >= cap { 0 } else { nxt };
}
