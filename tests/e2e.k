import std;
import ipc_shm from "..";

fn main() {
    var q = ipc_shm::ShmRing { cap: 2, slot_bytes: 128, .. };
    let s1 = ipc_shm::get_slot(q, 0);
    let s2 = ipc_shm::get_slot(q, 128);
    assert(s1.ok && s1.slot_idx == 0 && s2.ok && s2.slot_idx == 1 && s2.seq == 2);

    let full = ipc_shm::get_slot(q, 16);
    assert(!full.ok && full.rc == 2);
    assert(ipc_shm::shm_diagnostic(full.rc) == "shared ring full or peer exited");
    let e1 = ipc_shm::get_slot(q, 256);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
