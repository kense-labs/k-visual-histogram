import std;
import visual_histogram from "..";

fn main() {
    let r = visual_histogram::count_bins(100, 0, 100, 4);
    assert(r.ok && r.bin_index == 3);

    let oob = visual_histogram::count_bins(120, 0, 100, 4);
    assert(!oob.ok && oob.rc == 2);
    assert(visual_histogram::histogram_diagnostic(oob.rc) == "sample_out_of_domain");

    let mid = visual_histogram::count_bins(25, 0, 100, 4);
    assert(mid.ok && mid.bin_index == 1);
    print("E2E OK");
}
