import std;
import frontend_history from "..";

fn main() {
    var h = frontend_history::RouterHistory { index: 1, length: 4, max_len: 8 };
    let p = frontend_history::navigate(h, 0);
    assert(p.ok && h.index == 2 && h.length == 3);

    let f = frontend_history::navigate(h, 2);
    assert(!f.ok && f.rc == 2);
    assert(frontend_history::history_diagnostic(f.rc) == "history_boundary_reached");

    let b = frontend_history::navigate(h, 1);
    assert(b.ok && h.index == 1 && h.length == 3);
    print("E2E OK");
}
