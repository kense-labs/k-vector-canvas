namespace vector_canvas;

import std;
import .internal.vector_canvas_core;

struct CanvasContext {
    width:       i64 = 100,
    height:      i64 = 100,
    scale_milli: i64 = 1000,
    draw_count:  i64 = 0,
}

struct DrawResult {
    ok:           bool = false,
    rc:           i64  = 0,
    clipped_area: i64  = 0,
    draw_count:   i64  = 0,
}

inline fn canvas_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_canvas_dimensions"; }
    if rc == 2 { return "invalid_transform_scale"; }
    if rc == 3 { return "invalid_path_bounds"; }
    return "unknown_error";
}

inline fn draw_path(ctx: CanvasContext&, path_w: i64, path_h: i64) -> DrawResult {
    if ctx.width <= 0 || ctx.height <= 0 {
        return DrawResult { ok: false, rc: 1, .. };
    }
    if ctx.scale_milli <= 0 || ctx.scale_milli > 16000 {
        return DrawResult { ok: false, rc: 2, .. };
    }
    if path_w < 0 || path_h < 0 {
        return DrawResult { ok: false, rc: 3, .. };
    }
    let area = vector_canvas_core::scaled_overlap(path_w, path_h, ctx.scale_milli, ctx.width, ctx.height);
    ctx.draw_count += 1;
    return DrawResult { ok: true, rc: 0, clipped_area: area, draw_count: ctx.draw_count };
}
