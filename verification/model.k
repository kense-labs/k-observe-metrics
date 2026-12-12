import std;
import observe_metrics from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { var m = observe_metrics::Metrics { .. }; observe_metrics::register_counter(m, "x"); let x = 9223372036854775807 - i / 16; m.counts[0] = x;
        let d = i % 16 - 1; let ok = observe_metrics::increment(m, 0, d); let expect = d >= 0 && d <= i / 16;
        law(i, expect, ok, m.counts[0] == (if expect { x + d } else { x })); }
}
