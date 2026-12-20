import std;
import frontend_history from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for len in 1..4 {
        for cur in 0..3 {
            for op in 0..4 {
                if cur < len {
                    var h = frontend_history::RouterHistory { index: cur, length: len, max_len: 3 };
                    let exp = (op == 0 && cur + 1 < 3) || (op == 1 && cur > 0) || (op == 2 && cur + 1 < len);
                    let r = frontend_history::navigate(h, op);
                    let post = if exp {
                        if op == 0 { h.index == cur + 1 && h.length == cur + 2 }
                        else if op == 1 { h.index == cur - 1 && h.length == len }
                        else { h.index == cur + 1 && h.length == len }
                    } else {
                        r.rc > 0 && h.index == cur && h.length == len
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
