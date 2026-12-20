import std;
import realtime_rtmp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mts = [8, 9, 5];
    let tss = [39, 40, 80];
    for pub_on in 2 {
        for mi in 3 {
            for ti in 3 {
                var p = realtime_rtmp::new_publisher(128, pub_on == 1);
                p.last_ts_ms = 40;
                let r = realtime_rtmp::send_media(p, mts[mi], tss[ti], 200);
                let exp = pub_on == 1 && mi < 2 && tss[ti] >= 40;
                let post = if exp {
                    r.rc == 0 && r.chunks_emitted == 2 && p.last_ts_ms == tss[ti]
                } else {
                    r.rc != 0 && p.bytes_sent == 0 && p.last_ts_ms == 40
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
