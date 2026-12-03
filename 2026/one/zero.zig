const data = @embedFile("data.txt");

pub fn create() [1000]u8 {
    var buf: [1000]u8 = @splat(0);

    var i: usize = 0;
    while (i < data.len) : (i += 4) {
        const idx = read(data[i..][0..3]);
        buf[idx] += 1;
    }

    return buf;
}

fn read(buf: *const [3]u8) usize {
    var out: usize = 0;
    out += mul(buf[0], 100);
    out += mul(buf[1], 10);
    out += mul(buf[2], 1);
    return out;
}

fn mul(a: u8, b: u8) usize {
    return (@as(usize, a) - '0') * b;
}
