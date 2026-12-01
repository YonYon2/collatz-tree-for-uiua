//! By convention, root.zig is the root source file when making a package.
const std = @import("std");
const Io = std.Io;

pub const Edge = struct {
    v0: usize = 0,
    v1: usize = 0,
};

pub const Edges = std.AutoHashMap(usize, usize);
pub const Tree = std.AutoHashMap(usize, std.ArrayList(usize));

// for binary search
const S = struct {
    fn ordUSZ(context: usize, item: usize) std.math.Order {
        return std.math.order(context, item);
    }
};

pub fn generateCollatzBranches(allocator: std.mem.Allocator, tree: *Tree, edges: *Tree, N: usize) !void {
    // 1 to N-1
    var x_count: usize = 1;
    while (x_count < N) : (x_count += 2) {
        const x = x_count;
        // std.debug.print("\nX {} -> ", .{x});
        try tree.put(x, .empty);
        // depth m to double odd root by
        for (0..std.math.log2_int(usize, N / x) + 1) |m| {
            const it = x * std.math.pow(usize, 2, m);
            try tree.getEntry(x).?.value_ptr.append(allocator, it);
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
            // key is predecessor's odd root (y), value is struct with next odd root (x) and its index in doubling sequence
            const index: usize = std.math.log2_int(usize, m);
            const branch_entry = try edges.getOrPut(y);
            if (branch_entry.found_existing) {
                branch_entry.value_ptr.append(allocator, index);
            } else {
                branch_entry.value_ptr.* = .initCapacity(allocator, if (yKey) |yE| yE.?.value_ptr.items.len else index);
            }
            // try edges.put(y, .{ .next = x, .index = std.math.log2_int(usize, m) });
            // std.debug.print("\tx={}, y={}, b={} ", .{ x, y, b });
            if (yKey) |y_ntry| {
                const b_exists = std.sort.binarySearch(usize, tree.get(y).?.items, b, S.ordUSZ);
                if (b_exists) |_| {
                    break;
                } else {
                    // std.debug.print("(b not found)", .{});
                    var power = std.math.pow(usize, 2, y_ntry.value_ptr.items.len);
                    while (y * power <= b) {
                        try y_ntry.value_ptr.append(allocator, y * power);
                        // std.debug.print(" {}", .{y * power});
                        power = power * 2;
                    }
                }
            } else {
                var power: usize = 1;
                var y_ntry = try tree.getOrPutValue(y, .empty);
                // std.debug.print("(?added", .{});
                while (y * power <= b) {
                    try y_ntry.value_ptr.append(allocator, y * power);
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

// creates a list of edges where a . `edges` are empty before function call
pub fn buildCollatzSubtreeEdges(edges: *Edges, tree: Tree) !void {
    var tree_it = tree.iterator();
    // going to ignore the doubling branches
    // while (tree_it.next()) |branch| {
    //     if (branch.value_ptr.items.len > 1) {
    //         for (1..branch.value_ptr.items.len) |i| {
    //             // used to be (child, parent)
    //             try edges.put(branch.value_ptr.items[i - 1], branch.value_ptr.items[i]);
    //             // try edges.append(allocator, .{ .v1 = branch.value_ptr.items[i], .v0 = branch.value_ptr.items[i - 1] });
    //         }
    //     }
    //     // } else {
    //     //     std.debug.print("{} is alone\n", .{branch.key_ptr.*});
    //     //     try edges.put(branch.key_ptr.*, branch.key_ptr.*);
    //     // }
    // }

    // restart iterator
    tree_it = tree.iterator();
    while (tree_it.next()) |branch| {
        const x = branch.key_ptr.*;
        const b = 3 * x + 1;
        const m = b & (~b + 1);
        const y = b / m;
        // i = index of b in tree[y]
        // const i: usize = std.mem.find(usize, tree.get(y).?.items, &[1]usize{b}).?;
        // in copying what algorithm 6 does, I realize this is pretty pointless
        const i = std.sort.binarySearch(usize, tree.get(y).?.items, b, S.ordUSZ).?;
        try edges.put(tree.get(y).?.items[i], tree.get(x).?.items[0]);
        // try edges.append(allocator, .{ .v1 = tree.get(x).?.items[0], .v0 = tree.get(y).?.items[i] });
    }
    // add trivial cycle
    try edges.put(4, 1);
    // try edges.append(allocator, .{ .v1 = 1, .v0 = 4 });
}

/// new method after realizing buildCollatzSubtreeEdges is not entirely neccessary, it just puts the branch in a list of edges.
/// tree: dictionary with odd roots 1-N, each with its doubling sequence eitehr up to N or to a branching number (ex. for N=10, 1 is first doubled up to 8, but 16 is needed to branch to 3, so it is included)
/// if y exists
///     if b not found
///         keep doubling till b is included
/// else
///
const p = 0;
