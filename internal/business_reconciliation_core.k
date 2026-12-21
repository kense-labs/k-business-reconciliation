namespace business_reconciliation_core;

import std;

inline fn find_ref(refs: const i64[:], n: i64, target: i64) -> i64 {
    let lim = if n < refs.len { n } else { refs.len };
    for i in 0..lim {
        if refs[i] == target { return i; }
    }
    return -1;
}
