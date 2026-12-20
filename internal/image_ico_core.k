namespace image_ico_core;

import std;

fn u16_le(b: const u8[:], off: i64) -> i64 {
    return (b[off] as i64) + (b[off + 1] as i64) * 256;
}

fn u32_le(b: const u8[:], off: i64) -> i64 {
    return (b[off] as i64) + (b[off + 1] as i64) * 256 + (b[off + 2] as i64) * 65536 + (b[off + 3] as i64) * 16777216;
}

fn push_u16_le(out: u8[>..]&, v: i64) {
    out.push((v % 256) as u8);
    out.push(((v / 256) % 256) as u8);
}

fn push_u32_le(out: u8[>..]&, v: i64) {
    out.push((v % 256) as u8);
    out.push(((v / 256) % 256) as u8);
    out.push(((v / 65536) % 256) as u8);
    out.push(((v / 16777216) % 256) as u8);
}

fn build_ico(ico_type: i64, count: i64, corrupt_bounds: bool) -> u8[>..] {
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
