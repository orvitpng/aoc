const std = @import("std");

const zero = @import("zero.zig");

pub fn main() void {
    var list = zero.create();
    list[0] = std.math.maxInt(u8);

    var iter: Iter = .{ .list = &list };

    var one: usize = 0;
    var two: usize = 0;
    var three: usize = 0;
    while (iter.next()) |i| {
        if (list[i] < list[one]) {
            three = two;
            two = one;
            one = i;
        } else if (list[i] < list[two]) {
            three = two;
            two = i;
        } else if (list[i] < list[three])
            three = i;
    }

    std.debug.print("{d}\n", .{one * two * three});
}

const Iter = struct {
    list: []const u8,
    i: usize = 0,

    pub fn next(self: *@This()) ?usize {
        for (self.list[self.i..], self.i..) |val, i| {
            self.i += 1;
            if (val == 0)
                continue;
            return i;
        }
        return null;
    }
};
