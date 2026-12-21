namespace image_ico;

import std;
import .internal.image_ico_core;

struct IconCatalog {
    ok:        bool = false,
    rc:        i64  = 0,
    is_cursor: bool = false,
    count:     i64  = 0,
    best_size: i64  = 0,
    max_size:  i64  = 0,
}

inline fn ico_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_icondir_header"; }
    if rc == 2 { return "empty_icon_directory"; }
    if rc == 3 { return "entry_bounds_exceed_buffer"; }
    return "unknown_error";
}

inline fn build_ico_fixture(ico_type: i64, count: i64, corrupt_bounds: bool) -> u8[>..] {
    return image_ico_core::build_ico(ico_type, count, corrupt_bounds);
}

inline fn list_icons(data: const u8[:], target_size: i64) -> IconCatalog {
    if data.len < 6 || image_ico_core::u16_le(data, 0) != 0 {
        return IconCatalog { ok: false, rc: 1, .. };
    }
    let ico_type = image_ico_core::u16_le(data, 2);
    if ico_type != 1 && ico_type != 2 {
        return IconCatalog { ok: false, rc: 1, .. };
    }
    let count = image_ico_core::u16_le(data, 4);
    if count <= 0 || count > 64 {
        return IconCatalog { ok: false, rc: 2, .. };
    }
    let dir_end = 6 + count * 16;
    if dir_end > data.len {
        return IconCatalog { ok: false, rc: 3, .. };
    }
    var best:      i64 = 0;
    var best_diff: i64 = 1000000;
    var max_s:     i64 = 0;
    for i in 0..count {
        let eo = 6 + (i << 4);
        let rw = (if eo >= 0 && eo < data.len { data[eo] } else { 0 }) as i64;
        let w = if rw == 0 { 256 } else { rw };
        let sz = image_ico_core::u32_le(data, eo + 8);
        let off = image_ico_core::u32_le(data, eo + 12);
        if off < dir_end || sz <= 0 || off + sz > data.len {
            return IconCatalog { ok: false, rc: 3, .. };
        }
        if w > max_s { max_s = w; }
        let diff = abs(w - target_size);
        if diff < best_diff {
            best_diff = diff;
            best = w;
        }
    }
    return IconCatalog {
        ok:        true,
        rc:        0,
        is_cursor: ico_type == 2,
        count:     count,
        best_size: best,
        max_size:  max_s,
    };
}
