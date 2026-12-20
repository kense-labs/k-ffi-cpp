import std;
import ffi_cpp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for kind in -2..9 {
        for rep in 0..2 {
            let exp = kind >= 0 && kind <= 5;
            let want_fatal = kind == 3 || kind == 5;
            let r = ffi_cpp::translate_exception(kind);
            let post = if exp {
                r.rc == 0 && r.status_code == kind * 10 && r.unwound_blocked == (kind != 0) && r.fatal == want_fatal
            } else {
                r.rc == 1 && !r.unwound_blocked
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
