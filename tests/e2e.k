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
    // edge coverage
    let e_oob = etl_lineage::trace_field(p[..], 0, 0);
    assert(!e_oob.ok && e_oob.rc == 1 && etl_lineage::lineage_diagnostic(e_oob.rc) == "field id out of lineage graph bounds");
    let bad_p: i64[2] = [9, 0];
    let e_par = etl_lineage::trace_field(bad_p[..], 2, 1);
    assert(!e_par.ok && e_par.rc == 1);
    print("E2E OK");
}
