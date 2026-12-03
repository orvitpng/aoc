const std = @import("std");

const data = @embedFile("2026-1.txt");

pub fn main() void {
    var buf: [1000]u8 = @splat(0);

    {
        var i: usize = 0;
        while (i < data.len) : (i += 4) {
            const idx = read(data[i..][0..3]);
            buf[idx] += 1;
        }
    }

    var one: usize = 0;
    var two: usize = 0;
    var three: usize = 0;
    for (buf, 0..) |val, i| {
        if (val > buf[one]) {
            three = two;
            two = one;
            one = i;
        } else if (val > buf[two]) {
            three = two;
            two = i;
        } else if (val > buf[three])
            three = i;
    }

    std.debug.print("{d}\n", .{one * two * three});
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
