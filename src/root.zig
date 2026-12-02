//! By convention, root.zig is the root source file when making a package.
const std = @import("std");
const Io = std.Io;

pub const Edge = struct {
    v0: usize = 0,
    v1: usize = 0,
};

const Root = struct {
    seq: std.ArrayList(usize) = .empty,
    forks: std.ArrayList(usize) = .empty,
};

pub const Edges = std.AutoHashMap(usize, usize);
pub const Tree = std.AutoHashMap(usize, Root);

// for binary search
const S = struct {
    fn ordUSZ(context: usize, item: usize) std.math.Order {
        return std.math.order(context, item);
    }
};

// appends a value to an ArrayList like insertion sort with no duplicate values allowed (assumes array is already sorted)
pub fn insertSetSorted(allocator: std.mem.Allocator, comptime T: type, arr: *std.ArrayList(T), val: T) !void {
    for (arr.items, 0..) |n, i| {
        if (n > val) {
            try arr.insert(allocator, i, val);
            return;
        } else if (n == val) {
            return;
        }
    }
    try arr.append(allocator, val);
}

pub fn generateCollatzBranches(allocator: std.mem.Allocator, tree: *Tree, N: usize) !void {
    // 1 to N-1
    var x_count: usize = 1;
    while (x_count < N) : (x_count += 2) {
        const x = x_count;
        // std.debug.print("\nX {} -> ", .{x});
        try tree.put(x, .{});
        // depth m to double odd root by
        for (0..std.math.log2_int(usize, N / x) + 1) |m| {
            const it = x * std.math.pow(usize, 2, m);
            try tree.getEntry(x).?.value_ptr.seq.append(allocator, it);
            // std.debug.print("{} ", .{it});
        }
    }
    // all odd numbers from 3 to N
    x_count = 3;
    while (x_count <= N) : (x_count += 2) {
        var x = x_count;
        // std.debug.print("\n{}:\n", .{x});
        while (x != 1) {
            const b = 3 * x + 1;
            // largest power of 2 dividing b
            const m = b & (~b + 1);
            const y = b / m;
            const yKey = tree.getEntry(y);
            const index: usize = std.math.log2_int(usize, m);
            // key is predecessor's odd root (y), value is struct with next odd root (x) and its index in doubling sequence
            // yKey.?.value_ptr.forks.ensureTotalCapacity(allocator, )
            // defer {
            //     yKey.?.value_ptr.forks.append(allocator, index) catch break;
            // }
            // try edges.put(y, .{ .next = x, .index = std.math.log2_int(usize, m) });
            // std.debug.print("\tx={}, y={}, b={} ", .{ x, y, b });
            if (yKey) |y_ntry| {
                try insertSetSorted(allocator, usize, &y_ntry.value_ptr.forks, index);
                const b_exists = std.sort.binarySearch(usize, tree.get(y).?.seq.items, b, S.ordUSZ);
                if (b_exists) |_| {
                    break;
                } else {
                    // std.debug.print("(b not found)", .{});
                    var power = std.math.pow(usize, 2, y_ntry.value_ptr.seq.items.len);
                    while (y * power <= b) {
                        try y_ntry.value_ptr.seq.append(allocator, y * power);
                        // std.debug.print(" {}", .{y * power});
                        power = power * 2;
                    }
                }
            } else {
                // std.debug.print("this fucking happens {}.\n", .{y});
                var power: usize = 1;
                var y_ntry = try tree.getOrPutValue(y, .{});
                try insertSetSorted(allocator, usize, &y_ntry.value_ptr.forks, index);
                // std.debug.print("(?added", .{});
                while (y * power <= b) {
                    try y_ntry.value_ptr.seq.append(allocator, y * power);
                    // std.debug.print(" {}", .{y * power});
                    power = power * 2;
                }
                // std.debug.print(")", .{});
            }
            // std.debug.print("\n", .{});
            x = y;
        }
    }
}

test "insert values without repeats" {
    const bubbles = [_]i16{ 1, 3, 9, -1, 4, 4, 1, -2 };
    var bubble_list = try std.ArrayList(i16).initCapacity(std.testing.allocator, bubbles.len);
    defer bubble_list.deinit(std.testing.allocator);
    for (bubbles) |b| {
        try insertSetSorted(std.testing.allocator, i16, &bubble_list, b);
    }
    std.debug.print("\n{any}\n", .{bubble_list.items});
}
