import std;
import ml_metrics from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for t0 in 0..3 {
        for p0 in 0..2 {
            for p1 in 0..2 {
                let yt = [t0, 1];
                let yp = [p0, p1];
                let res = ml_metrics::confusion_matrix(yt[..], yp[..]);
                let expected = t0 <= 1;
                let post = if expected {
                    res.rc == 0 && (res.tp + res.fp + res.tn + res.fn_cnt) == 2 && res.accuracy >= 0.0 && res.accuracy <= 1.0 && res.f1 >= 0.0 && res.f1 <= 1.0
                } else {
                    res.rc == 2
                };
                law(idx, expected, res.ok, post);
                idx += 1;
            }
        }
    }
}
