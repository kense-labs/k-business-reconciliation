import std;
import business_reconciliation from "..";

fn main() {
    let lr: const i64[2] = [10, 20];
    let la: const i64[2] = [100, 200];
    let br: const i64[2] = [20, 10];
    let ba: const i64[2] = [200, 100];
    let r = business_reconciliation::match_entries(lr[..], la[..], 2, br[..], ba[..], 2);
    assert(r.ok && r.matched == 2 && r.mismatched == 0 && r.balanced);

    let bad = business_reconciliation::match_entries(lr[..], la[..], 0, br[..], ba[..], 2);
    assert(!bad.ok && bad.rc == 1);
    assert(business_reconciliation::reconciliation_diagnostic(bad.rc) == "empty_reconciliation_input");

    let br_miss: const i64[2] = [99, 10];
    let rm = business_reconciliation::match_entries(lr[..], la[..], 2, br_miss[..], ba[..], 2);
    assert(rm.ok && rm.mismatched == 1 && !rm.balanced);
    assert(business_reconciliation::reconciliation_diagnostic(0) == "ok");
    print("E2E OK");
}
