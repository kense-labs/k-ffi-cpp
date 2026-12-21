namespace ffi_cpp;

import std;
import .internal.ffi_cpp_core;

struct BoundaryStatus {
    ok:              bool = false,
    rc:              i64  = 0,
    status_code:     i64  = 0,
    unwound_blocked: bool = false,
    fatal:           bool = false,
}

inline fn cpp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "unrecognized C++ exception category";
}

// kind: 0=none, 1=invalid_arg, 2=out_of_range, 3=bad_alloc, 4=runtime_error, 5=unknown
inline fn translate_exception(kind: i64) -> BoundaryStatus {
    let sc = ffi_cpp_core::map_cpp_status(kind);
    if sc < 0 {
        return BoundaryStatus { ok: false, rc: 1, .. };
    }
    let fatal = kind == 3 || kind == 5;
    return BoundaryStatus {
        ok:              true,
        rc:              0,
        status_code:     sc,
        unwound_blocked: kind != 0,
        fatal:           fatal,
    };
}
