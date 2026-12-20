import std;
import realtime_rtmp from "..";

fn main() {
    // 01: send video (9) and same-timestamp audio (8) frames
    var pub = realtime_rtmp::new_publisher(128, true);
    let r1 = realtime_rtmp::send_media(pub, 9, 40, 300);
    assert(r1.ok && r1.chunks_emitted == 3 && r1.total_sent == 300);
    let r2 = realtime_rtmp::send_media(pub, 8, 40, 128);
    assert(r2.ok && r2.chunks_emitted == 1 && r2.total_sent == 428);

    // 02: diagnostics for timestamp regression, bad type, not publishing
    let e1 = realtime_rtmp::send_media(pub, 9, 39, 100);
    assert(!e1.ok && e1.rc == 3 && realtime_rtmp::rtmp_diagnostic(e1.rc) == "non_monotonic_media_timestamp");
    let e2 = realtime_rtmp::send_media(pub, 7, 50, 100);
    assert(!e2.ok && e2.rc == 2 && realtime_rtmp::rtmp_diagnostic(e2.rc) == "invalid_chunk_size_or_msg_type");
    var idle = realtime_rtmp::new_publisher(128, false);
    let e3 = realtime_rtmp::send_media(idle, 9, 0, 100);
    assert(!e3.ok && e3.rc == 1 && realtime_rtmp::rtmp_diagnostic(e3.rc) == "rtmp_not_in_publishing_state");

    // 03: script metadata (18) replay
    let r3 = realtime_rtmp::send_media(pub, 18, 60, 256);
    assert(r3.ok && r3.chunks_emitted == 2);
    // diagnostic coverage
    assert(realtime_rtmp::rtmp_diagnostic(0) == "ok");
    assert(realtime_rtmp::rtmp_diagnostic(1) == "rtmp_not_in_publishing_state");
    assert(realtime_rtmp::rtmp_diagnostic(2) == "invalid_chunk_size_or_msg_type");
    assert(realtime_rtmp::rtmp_diagnostic(3) == "non_monotonic_media_timestamp");
    assert(realtime_rtmp::rtmp_diagnostic(99) == "unknown_rtmp_error");
    assert(realtime_rtmp::rtmp_diagnostic(-1) == "unknown_rtmp_error");
    print("E2E OK");
}
