namespace image_ico_core;

import std;

inline fn u16_le(b: const u8[:], off: i64) -> i64 {
    let i0 = off; let i1 = off + 1; let b0: i64 = if i0 >= 0 && i0 < b.len { b[i0] } else { 0 }; let b1: i64 = if i1 >= 0 && i1 < b.len { b[i1] } else { 0 }; return b0 | (b1 << 8);
}

inline fn u32_le(b: const u8[:], off: i64) -> i64 {
    let i0 = off; let i1 = off + 1; let i2 = off + 2; let i3 = off + 3; let b0: i64 = if i0 >= 0 && i0 < b.len { b[i0] } else { 0 }; let b1: i64 = if i1 >= 0 && i1 < b.len { b[i1] } else { 0 }; let b2: i64 = if i2 >= 0 && i2 < b.len { b[i2] } else { 0 }; let b3: i64 = if i3 >= 0 && i3 < b.len { b[i3] } else { 0 }; return b0 | (b1 << 8) | (b2 << 16) | (b3 << 24);
}

inline fn push_u16_le(out: u8[>..]&, v: i64) {
    out.push((v & 255) as u8);
    out.push(((v >> 8) & 255) as u8);
}

inline fn push_u32_le(out: u8[>..]&, v: i64) {
    out.push((v & 255) as u8);
    out.push(((v >> 8) & 255) as u8);
    out.push(((v >> 16) & 255) as u8);
    out.push(((v >> 24) & 255) as u8);
}

inline fn build_ico(ico_type: i64, count: i64, corrupt_bounds: bool) -> u8[>..] {
    var out: u8[>..] = [];
    push_u16_le(out, 0);
    push_u16_le(out, ico_type);
    push_u16_le(out, count);
    let base_off = 6 + count * 16;
    let dims: i64[3] = [16, 32, 0];
    for i in 0..count {
        let d = dims[i % 3];
        out.push(d as u8);
        out.push(d as u8);
        out.push(0);
        out.push(0);
        push_u16_le(out, 1);
        push_u16_le(out, 32);
        let sz: i64 = if corrupt_bounds && i == count - 1 { 20 } else { 8 };
        push_u32_le(out, sz);
        push_u32_le(out, base_off + i * 8);
    }
    for _ in 0..(count * 8) {
        out.push(1);
    }
    return out;
}
