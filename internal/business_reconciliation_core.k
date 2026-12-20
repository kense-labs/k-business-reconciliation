namespace business_reconciliation_core;

import std;

fn find_ref(refs: const i64[:], n: i64, target: i64) -> i64 {
    for i in 0..n {
        if refs[i] == target { return i; }
    }
    return -1;
}
