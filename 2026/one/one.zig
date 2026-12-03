const std = @import("std");

const zero = @import("zero.zig");

pub fn main() void {
    const list = zero.create();

    var one: usize = 0;
    var two: usize = 0;
    var three: usize = 0;
    for (list[1..], 1..) |val, i| {
        if (val > list[one]) {
            three = two;
            two = one;
            one = i;
        } else if (val > list[two]) {
            three = two;
            two = i;
        } else if (val > list[three])
            three = i;
    }

    std.debug.print("{d}\n", .{one * two * three});
}
