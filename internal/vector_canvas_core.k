namespace vector_canvas_core;

import std;

inline fn scaled_overlap(w: i64, h: i64, scale_m: i64, cw: i64, ch: i64) -> i64 {
    let sw = (w * scale_m) / 1000;
    let sh = (h * scale_m) / 1000;
    let iw = min(sw, cw);
    let ih = min(sh, ch);
    if iw <= 0 || ih <= 0 { return 0; }
    return iw * ih;
}
