namespace ipc_shm;

import std;
import .internal.ipc_shm_core;

struct ShmRing {
    cap:        i64  = 4,
    slot_bytes: i64  = 256,
    head:       i64  = 0,
    tail:       i64  = 0,
    len:        i64  = 0,
    peer_alive: bool = true,
    next_seq:   i64  = 1,
}

struct SlotClaim {
    ok:       bool = false,
    rc:       i64  = 0,
    slot_idx: i64  = -1,
    seq:      i64  = 0,
}

inline fn shm_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "payload exceeds shared ring slot size"; }
    return "shared ring full or peer exited";
}

inline fn get_slot(q: ShmRing&, payload_bytes: i64) -> SlotClaim {
    if payload_bytes < 0 || payload_bytes > q.slot_bytes {
        return SlotClaim { ok: false, rc: 1, .. };
    }
    if !q.peer_alive || q.len >= q.cap {
        return SlotClaim { ok: false, rc: 2, .. };
    }
    let idx = q.tail;
    let seq = q.next_seq;
    q.tail = ipc_shm_core::advance(q.tail, q.cap);
    q.len += 1;
    q.next_seq += 1;
    return SlotClaim { ok: true, rc: 0, slot_idx: idx, seq: seq };
}
