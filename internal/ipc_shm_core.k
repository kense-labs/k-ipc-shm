namespace ipc_shm_core;

import std;

fn advance(pos: i64, cap: i64) -> i64 {
    return (pos + 1) % cap;
}
