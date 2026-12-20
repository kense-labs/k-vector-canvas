import std;
import vector_canvas from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let scs: i64[3] = [0, 1000, 2000];
    let pws: i64[2] = [-5, 40];
    for si in 0..3 {
        for pi in 0..2 {
            for cw_ok in 0..2 {
                let cw: i64 = if cw_ok == 1 { 50 } else { 0 };
                let sc = scs[si];
                let pw = pws[pi];
                var c = vector_canvas::CanvasContext { width: cw, height: 50, scale_milli: sc, draw_count: 0 };
                let res = vector_canvas::draw_path(c, pw, 20);
                let exp = (cw_ok == 1) && (sc > 0) && (pw >= 0);
                let post = if exp {
                    res.rc == 0 && res.draw_count == 1 && res.clipped_area <= cw * 50
                } else {
                    res.rc > 0 && res.draw_count == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
