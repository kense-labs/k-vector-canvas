import std;
import vector_canvas from "..";

fn main() {
    var c = vector_canvas::CanvasContext { width: 100, height: 100, scale_milli: 2000, draw_count: 0 };
    let r = vector_canvas::draw_path(c, 30, 60);
    assert(r.ok && r.clipped_area == 60 * 100 && r.draw_count == 1);

    var bad = vector_canvas::CanvasContext { width: 100, height: 100, scale_milli: 0, draw_count: 0 };
    let e = vector_canvas::draw_path(bad, 10, 10);
    assert(!e.ok && e.rc == 2);
    assert(vector_canvas::canvas_diagnostic(e.rc) == "invalid_transform_scale");

    let r2 = vector_canvas::draw_path(c, 10, 10);
    assert(r2.ok && r2.clipped_area == 400 && r2.draw_count == 2);
    print("E2E OK");
}
