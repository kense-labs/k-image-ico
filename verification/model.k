import std;
import image_ico from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for t in 1..4 {
        for cnt in 0..4 {
            for bad in 0..2 {
                let buf = image_ico::build_ico_fixture(t, cnt, bad == 1);
                let res = image_ico::list_icons(buf[..], 32);
                let exp = (t == 1 || t == 2) && (cnt > 0) && (bad == 0);
                let exp_max = if cnt >= 3 { 256 } else if cnt == 2 { 32 } else { 16 };
                let post = if exp {
                    res.rc == 0 && res.count == cnt && res.max_size == exp_max
                } else {
                    res.rc > 0 && res.count == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
