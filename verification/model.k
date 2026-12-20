import std;
import etl_lineage from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cyc in 0..2 {
        for tgt in 0..4 {
            let p: i64[3] = [if cyc == 1 { 2 } else { -1 }, 0, 1];
            let exp = tgt < 3 && cyc == 0;
            let r = etl_lineage::trace_field(p[..], 3, tgt);
            let post = if exp { r.rc == 0 && r.root_field == 0 && r.hops == tgt } else { r.rc > 0 && r.root_field == -1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
