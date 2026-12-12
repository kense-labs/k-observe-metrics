import std;
import observe_metrics from "..";

fn main() {
    var m = observe_metrics::Metrics { .. }; let a = observe_metrics::register_counter(m, "requests_total");
    assert(a == 0 && observe_metrics::register_counter(m, "requests_total") == a && observe_metrics::register_counter(m, "bad name") == -1);
    assert(observe_metrics::increment(m, a, 3) && observe_metrics::increment(m, a, 4) && m.counts[a] == 7);
    print("E2E OK");
}
