import std;
import ipc_shm from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sizes = [-1, 0, 64, 300];
    for alive in 0..2 {
        for cur in 0..4 {
            for si in 0..4 {
                let sz = sizes[si];
                var q = ipc_shm::ShmRing { cap: 3, slot_bytes: 256, len: cur, peer_alive: alive == 1, .. };
                let exp = sz >= 0 && sz <= 256 && alive == 1 && cur < 3;
                let r = ipc_shm::get_slot(q, sz);
                let post = if exp { r.rc == 0 && q.len == cur + 1 && r.seq == 1 } else { r.rc > 0 && q.len == cur };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
