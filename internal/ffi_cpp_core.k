namespace ffi_cpp_core;

import std;

inline fn map_cpp_status(kind: i64) -> i64 {
    if kind == 0 { return 0; }
    if kind == 1 { return 10; } // invalid_argument
    if kind == 2 { return 20; } // out_of_range
    if kind == 3 { return 30; } // bad_alloc
    if kind == 4 { return 40; } // runtime_error
    if kind == 5 { return 50; } // unknown (...)
    return -1;
}
