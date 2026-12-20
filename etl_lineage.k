namespace etl_lineage;

import std;
import .internal.etl_lineage_core;

struct LineageTrace {
    ok:         bool = false,
    rc:         i64  = 0,
    root_field: i64  = -1,
    hops:       i64  = 0,
}

fn lineage_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "field id out of lineage graph bounds"; }
    return "cyclic field lineage detected";
}

// parent[f] = upstream field id, or -1 if root source
fn trace_field(parent: const i64[:], n: i64, target: i64) -> LineageTrace {
    if n <= 0 || n > 8 || n > parent.len || target < 0 || target >= n {
        return LineageTrace { ok: false, rc: 1, root_field: -1, hops: 0 };
    }
    var visited: bool[8] = [false; 8];
    var cur = target;
    var hops: i64 = 0;
    while true {
        if visited[cur] { return LineageTrace { ok: false, rc: 2, root_field: -1, hops: 0 }; }
        visited[cur] = true;
        let p = parent[cur];
        if p == -1 {
            return LineageTrace { ok: true, rc: 0, root_field: cur, hops: hops };
        }
        if !etl_lineage_core::has_parent(p, n) {
            return LineageTrace { ok: false, rc: 1, root_field: -1, hops: 0 };
        }
        cur = p;
        hops += 1;
    }
    return LineageTrace { ok: false, rc: 2, root_field: -1, hops: 0 };
}
