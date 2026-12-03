const std = @import("std");

const data = @embedFile("data.txt");

const colors = "roygbv";
const len: u8 = @intCast(colors.len);

pub fn main() void {
    var iter: Iter = .{};

    var i: u16 = 0;
    var old: u8 = 0;
    while (iter.next()) |new| {
        defer old = new;
        switch (old < new) {
            true => i += new - old,
            false => i += (len - old) + new,
        }
    }

    std.debug.print("{d}\n", .{i});
}

fn color(byte: u8) ?u8 {
    return switch (byte) {
        'r' => 0,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        'v' => 5,
        '\n' => null,
        else => unreachable,
    };
}

const Iter = struct {
    i: usize = 0,

    pub fn next(self: *@This()) ?u8 {
        defer self.i += 1;
        return switch (data[self.i]) {
            '\n' => null,
            inline else => |byte| @intCast(
                std.mem.findScalar(
                    u8,
                    colors,
                    byte,
                ) orelse unreachable,
            ),
        };
    }
};
