import std;
import math;
import ml_metrics from "..";

fn main() {
    let yt = [1, 1, 0, 0];
    let yp = [1, 0, 0, 1];
    let r = ml_metrics::confusion_matrix(yt[..], yp[..]);
    assert(r.ok && r.tp == 1 && r.fp == 1 && r.tn == 1 && r.fn_cnt == 1 && abs(r.accuracy - 0.5) < 1.0e-12 && abs(r.f1 - 0.5) < 1.0e-12);

    let bad_y = [1, 2];
    let yp2 = [1, 0];
    let bad = ml_metrics::confusion_matrix(bad_y[..], yp2[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(ml_metrics::metrics_diagnostic(bad.rc) == "labels must be binary (0 or 1)");
    print("E2E OK");
}
