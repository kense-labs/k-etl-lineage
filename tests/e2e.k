import std;
import etl_lineage from "..";

fn main() {
    // 0 <- 1 <- 2 (0 is root)
    let p: i64[3] = [-1, 0, 1];
    let r = etl_lineage::trace_field(p[..], 3, 2);
    assert(r.ok && r.root_field == 0 && r.hops == 2);

    // cycle 0 <- 1 <- 0
    let cyc: i64[2] = [1, 0];
    let bad = etl_lineage::trace_field(cyc[..], 2, 1);
    assert(!bad.ok && bad.rc == 2);
    assert(etl_lineage::lineage_diagnostic(bad.rc) == "cyclic field lineage detected");
    print("E2E OK");
}
