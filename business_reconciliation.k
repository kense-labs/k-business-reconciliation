namespace business_reconciliation;

import std;
import .internal.business_reconciliation_core;

struct ReconcileReport {
    ok:         bool = false,
    rc:         i64  = 0,
    matched:    i64  = 0,
    mismatched: i64  = 0,
    balanced:   bool = false,
}

inline fn reconciliation_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty_reconciliation_input";
}

inline fn match_entries(led_refs: const i64[:], led_amts: const i64[:], ln: i64, bank_refs: const i64[:], bank_amts: const i64[:], bn: i64) -> ReconcileReport {
    if ln <= 0 || bn <= 0 || ln > led_refs.len || ln > led_amts.len || bn > bank_refs.len || bn > bank_amts.len {
        return ReconcileReport { ok: false, rc: 1, .. };
    }
    var matched:    i64 = 0;
    var mismatched: i64 = 0;
    for i in 0..ln {
        let j_hit = business_reconciliation_core::find_ref(bank_refs, bn, led_refs[i]);
        let found = j_hit >= 0;
        if j_hit < 0 || j_hit >= bank_amts.len {
            mismatched += 1;
            continue;
        }
        if found && bank_amts[j_hit] == led_amts[i] {
            matched += 1;
        } else {
            mismatched += 1;
        }
    }
    return ReconcileReport { ok: true, rc: 0, matched: matched, mismatched: mismatched, balanced: mismatched == 0 && ln == bn };
}
