import std;
import visual_histogram from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for b_i in 0..3 {
        for v_i in 0..6 {
            let bins = if b_i == 0 { 0 } else if b_i == 1 { 4 } else { 5 };
            let v = if v_i == 0 { -5 } else if v_i == 1 { 0 } else if v_i == 2 { 25 } else if v_i == 3 { 75 } else if v_i == 4 { 100 } else { 110 };
            let exp = bins > 0 && v >= 0 && v <= 100;
            let r = visual_histogram::count_bins(v, 0, 100, bins);
            let eb = if !exp { -1 } else if v == 100 { bins - 1 } else { (v * bins) / 100 };
            let post = if exp {
                r.rc == 0 && r.bin_index == eb && r.bin_index >= 0 && r.bin_index < bins
            } else {
                r.rc > 0 && r.bin_index == -1
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
