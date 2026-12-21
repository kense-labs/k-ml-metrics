namespace ml_metrics_core;

import std;

inline fn safe_div(a: f64, b: f64) -> f64 {
    return if b > 0.0 { a / b } else { 0.0 };
}
