import std;
import ffi_cpp from "..";

fn main() {
    let ok = ffi_cpp::translate_exception(0);
    assert(ok.ok && ok.status_code == 0 && !ok.unwound_blocked && !ok.fatal);
    let oom = ffi_cpp::translate_exception(3);
    assert(oom.ok && oom.status_code == 30 && oom.unwound_blocked && oom.fatal);
    let rt = ffi_cpp::translate_exception(4);
    assert(rt.ok && rt.status_code == 40 && !rt.fatal);

    let bad = ffi_cpp::translate_exception(9);
    assert(!bad.ok && bad.rc == 1);
    assert(ffi_cpp::cpp_diagnostic(bad.rc) == "unrecognized C++ exception category");
    print("E2E OK");
}
