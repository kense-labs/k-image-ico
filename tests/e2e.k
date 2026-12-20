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
    print("E2E OK");
}
