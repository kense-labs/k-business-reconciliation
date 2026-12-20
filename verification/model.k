import std;
import business_reconciliation from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let lns:  const i64[2] = [0, 2];
    let b1rs: const i64[2] = [20, 99];
    let b1as: const i64[4] = [100, 150, 200, 250];
    for li in 0..2 {
        for ri in 0..2 {
            for ai in 0..4 {
                let lr: const i64[2] = [10, 20];
                let la: const i64[2] = [100, 200];
                let br: const i64[2] = [10, b1rs[ri]];
                let ba: const i64[2] = [100, b1as[ai]];
                let exp = lns[li] > 0;
                let r = business_reconciliation::match_entries(lr[..], la[..], lns[li], br[..], ba[..], 2);
                let second_ok = b1rs[ri] == 20 && b1as[ai] == 200;
                let wm = if second_ok { 2 } else { 1 };
                let post = if exp { r.rc == 0 && r.matched == wm && r.balanced == second_ok } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
