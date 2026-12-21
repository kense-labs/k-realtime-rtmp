namespace realtime_rtmp;
import std;
import .internal.realtime_rtmp_core;

struct RtmpPublisher {
    publishing: bool = false,
    chunk_size: i64  = 128,
    last_ts_ms: i64  = 0,
    bytes_sent: i64  = 0,
}

struct SendResult {
    ok:             bool = false,
    rc:             i64  = 0,
    chunks_emitted: i64  = 0,
    total_sent:     i64  = 0,
}

inline fn new_publisher(chunk_size: i64, publishing: bool) -> RtmpPublisher {
    return RtmpPublisher { publishing: publishing, chunk_size: chunk_size, last_ts_ms: 0, bytes_sent: 0 };
}

inline fn rtmp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "rtmp_not_in_publishing_state"; }
    if rc == 2 { return "invalid_chunk_size_or_msg_type"; }
    if rc == 3 { return "non_monotonic_media_timestamp"; }
    return "unknown_rtmp_error";
}

inline fn send_media(st: RtmpPublisher&, msg_type: i64, ts_ms: i64, payload_len: i64) -> SendResult {
    if !st.publishing {
        return SendResult { ok: false, rc: 1, total_sent: st.bytes_sent, .. };
    }
    if st.chunk_size < 128 || st.chunk_size > 65536 || !realtime_rtmp_core::valid_msg_type(msg_type) || payload_len <= 0 {
        return SendResult { ok: false, rc: 2, total_sent: st.bytes_sent, .. };
    }
    if ts_ms < st.last_ts_ms {
        return SendResult { ok: false, rc: 3, total_sent: st.bytes_sent, .. };
    }
    let chunks = realtime_rtmp_core::ceil_div(payload_len, st.chunk_size);
    st.last_ts_ms = ts_ms;
    st.bytes_sent += payload_len;
    return SendResult { ok: true, rc: 0, chunks_emitted: chunks, total_sent: st.bytes_sent };
}
