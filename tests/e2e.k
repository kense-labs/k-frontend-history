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
    assert(frontend_history::history_diagnostic(0) == "ok");
    assert(frontend_history::history_diagnostic(1) == "invalid_navigation_op");
    assert(frontend_history::history_diagnostic(2) == "history_boundary_reached");
    assert(frontend_history::history_diagnostic(99) == "unknown_error");
    var cov_s_1 = frontend_history::RouterHistory { index: 1, length: 0, max_len: 8 };
    let cov_r_1 = frontend_history::navigate(cov_s_1, 0);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_fwd = frontend_history::navigate(h, 2);
    assert(cov_fwd.ok && h.index == 2);
    var cov_hf = frontend_history::RouterHistory { index: 1, length: 2, max_len: 2 };
    let cov_cap = frontend_history::navigate(cov_hf, 0);
    assert(!cov_cap.ok && cov_cap.rc == 2);
    print("E2E OK");
}
