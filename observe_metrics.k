namespace observe_metrics;

import std;

struct Metrics { names: u8[..63][64] = [default<u8[..63]>(); 64], counts: i64[64] = [0; 64], n: i64 = 0 }
fn register_counter(m: Metrics&, name: const u8[:]) -> i64 {
    if name.len == 0 || name.len > 63 { return -1; }
    for j in name.len { let c = name[j]; if !(c == '_' || (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (j > 0 && c >= '0' && c <= '9')) { return -1; } }
    for i in m.n { if name == m.names[i][..] { return i; } }
    if m.n == 64 { return -1; } m.names[m.n] = name; m.n += 1; return m.n - 1;
}
fn increment(m: Metrics&, i: i64, delta: i64) -> bool {
    if i < 0 || i >= m.n || delta < 0 || delta > 9223372036854775807 - m.counts[i] { return false; }
    m.counts[i] += delta; return true;
}
