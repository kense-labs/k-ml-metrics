namespace ml_metrics;

import std;
import .internal.ml_metrics_core;

struct MetricsReport {
    ok:        bool = false,
    rc:        i64  = 0,
    tp:        i64  = 0,
    fp:        i64  = 0,
    tn:        i64  = 0,
    fn_cnt:    i64  = 0,
    accuracy:  f64  = 0.0,
    precision: f64  = 0.0,
    recall:    f64  = 0.0,
    f1:        f64  = 0.0,
}

inline fn metrics_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid or mismatched label vectors"; }
    return "labels must be binary (0 or 1)";
}

inline fn confusion_matrix(y_true: const i64[:], y_pred: const i64[:]) -> MetricsReport {
    let n = y_true.len;
    if n < 1 || y_pred.len != n {
        return MetricsReport { ok: false, rc: 1, .. };
    }
    var out = MetricsReport { ok: true, rc: 0, .. };
    for i in 0..n {
        if y_true[i] != 0 && y_true[i] != 1 { return MetricsReport { ok: false, rc: 2, .. }; }
        if y_pred[i] != 0 && y_pred[i] != 1 { return MetricsReport { ok: false, rc: 2, .. }; }
        if y_true[i] == 1 && y_pred[i] == 1 { out.tp += 1; }
        else if y_true[i] == 0 && y_pred[i] == 1 { out.fp += 1; }
        else if y_true[i] == 0 && y_pred[i] == 0 { out.tn += 1; }
        else { out.fn_cnt += 1; }
    }
    out.accuracy = ((out.tp + out.tn) * 1.0) / (n * 1.0);
    out.precision = ml_metrics_core::safe_div(out.tp * 1.0, (out.tp + out.fp) * 1.0);
    out.recall = ml_metrics_core::safe_div(out.tp * 1.0, (out.tp + out.fn_cnt) * 1.0);
    out.f1 = ml_metrics_core::safe_div(2.0 * out.precision * out.recall, out.precision + out.recall);
    return out;
}
