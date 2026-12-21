namespace realtime_rtmp_core;
import std;

inline fn ceil_div(a: i64, b: i64) -> i64 { return (a + b - 1) / b; }

inline fn valid_msg_type(mt: i64) -> bool {
    return mt == 8 || mt == 9 || mt == 18;
}
