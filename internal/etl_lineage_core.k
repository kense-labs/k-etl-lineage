namespace etl_lineage_core;

import std;

fn has_parent(p: i64, n: i64) -> bool {
    return p >= 0 && p < n;
}
