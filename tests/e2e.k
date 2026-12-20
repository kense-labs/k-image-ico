import std;
import image_ico from "..";

fn main() {
    let raw = image_ico::build_ico_fixture(1, 3, false);
    let r = image_ico::list_icons(raw[..], 240);
    assert(r.ok && r.rc == 0 && r.count == 3 && r.best_size == 256 && r.max_size == 256 && !r.is_cursor);

    let bad = image_ico::build_ico_fixture(1, 2, true);
    let e = image_ico::list_icons(bad[..], 32);
    assert(!e.ok && e.rc == 3);
    assert(image_ico::ico_diagnostic(e.rc) == "entry_bounds_exceed_buffer");

    let cur = image_ico::build_ico_fixture(2, 2, false);
    let r2 = image_ico::list_icons(cur[..], 30);
    assert(r2.ok && r2.is_cursor && r2.best_size == 32);
    assert(image_ico::ico_diagnostic(0) == "ok");
    assert(image_ico::ico_diagnostic(1) == "invalid_icondir_header");
    assert(image_ico::ico_diagnostic(2) == "empty_icon_directory");
    assert(image_ico::ico_diagnostic(3) == "entry_bounds_exceed_buffer");
    assert(image_ico::ico_diagnostic(99) == "unknown_error");
    let cov_r_1 = image_ico::list_icons("", 240);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_bt = image_ico::build_ico_fixture(9, 1, false);
    let cov_e1 = image_ico::list_icons(cov_bt[..], 32);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    let cov_z = image_ico::build_ico_fixture(1, 0, false);
    let cov_e2 = image_ico::list_icons(cov_z[..], 32);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    let cov_e3 = image_ico::list_icons(raw[0..10], 32);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    print("E2E OK");
}
