namespace frontend_history;

import std;
import .internal.frontend_history_core;

struct RouterHistory {
    index:   i64 = 0,
    length:  i64 = 1,
    max_len: i64 = 8,
}

struct NavResult {
    ok:     bool = false,
    rc:     i64  = 0,
    index:  i64  = 0,
    length: i64  = 0,
}

inline fn history_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_navigation_op"; }
    if rc == 2 { return "history_boundary_reached"; }
    return "unknown_error";
}

// op: 0=push, 1=back, 2=forward
inline fn navigate(hist: RouterHistory&, op: i64) -> NavResult {
    if !frontend_history_core::valid_op(op) || hist.length <= 0 || hist.index < 0 || hist.index >= hist.length {
        return NavResult { ok: false, rc: 1, index: hist.index, length: hist.length };
    }
    if op == 1 {
        if hist.index == 0 { return NavResult { ok: false, rc: 2, index: hist.index, length: hist.length }; }
        hist.index -= 1;
        return NavResult { ok: true, rc: 0, index: hist.index, length: hist.length };
    }
    if op == 2 {
        if hist.index + 1 >= hist.length { return NavResult { ok: false, rc: 2, index: hist.index, length: hist.length }; }
        hist.index += 1;
        return NavResult { ok: true, rc: 0, index: hist.index, length: hist.length };
    }
    if hist.index + 1 >= hist.max_len {
        return NavResult { ok: false, rc: 2, index: hist.index, length: hist.length };
    }
    hist.index += 1;
    hist.length = hist.index + 1;
    return NavResult { ok: true, rc: 0, index: hist.index, length: hist.length };
}
