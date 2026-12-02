const std = @import("std");
const collatz_tree = @import("collatz_tree_for_uiua");

pub fn main(init: std.process.Init) !void {
    // Prints to stderr, unbuffered, ignoring potential errors.
    std.debug.print("All your {s} are belong to us.\n", .{"codebase"});
    const allocator = init.arena.allocator();
    // upper bound N
    const args = try init.minimal.args.toSlice(allocator);
    // for (args) |arg| {
    //     std.log.info("arg: {s}", .{arg});
    // }
    const upper_bound = if (args.len > 1) std.fmt.parseUnsigned(usize, args[1], 10) catch 100 else 100;
    var tree = collatz_tree.Tree.init(allocator);
    defer {
        var tree_values_it = tree.valueIterator();
        while (tree_values_it.next()) |val| {
            val.seq.deinit(allocator);
            val.forks.deinit(allocator);
        }
        tree.deinit();
    }
    try collatz_tree.generateCollatzBranches(allocator, &tree, upper_bound);
    std.debug.print("cap: {}\n", .{tree.capacity()});

    // depth first search to display edges length-wise (longer = deeper)
    var branch_queue = std.Deque(collatz_tree.Edge).empty;
    defer branch_queue.deinit(allocator);
    // v0 = key, v1 = depth
    try branch_queue.pushBack(allocator, .{ .v0 = 1, .v1 = 0 });
    // ignore 4 branch and traverse all leaf nodes, counting depth
    var current_odd_root: usize = 1;
    var max_dist: usize = 0;
    max_dist = 0;
    var curr_dist: usize = 0;
    var run = true;
    while (run) {
        const info = branch_queue.popFront().?;
        current_odd_root = info.v0;
        curr_dist = info.v1;
        const root_info = tree.get(current_odd_root).?;
        for (root_info.forks.items) |f| {
            const next_branch = collatz_tree.Edge{ .v0 = (root_info.seq.items[f] - 1) / 3, .v1 = curr_dist + f + 1 };
            try branch_queue.pushBack(allocator, next_branch);
        }
        curr_dist += root_info.seq.items.len;
        max_dist = @max(max_dist, curr_dist);
        run = branch_queue.len > 0;
    }
    std.debug.print("\nmax depth: {}\n", .{max_dist});
}

test "number of branches" {
    const allocator = std.testing.allocator;
    for (1..6 + 1) |i| {
        const upper_bound = try std.math.powi(usize, 10, i);
        var edges = collatz_tree.Edges.empty;
        defer {
            edges.deinit(allocator);
        }
        var tree = collatz_tree.Tree.init(allocator);
        defer {
            var tree_values_it = tree.valueIterator();
            while (tree_values_it.next()) |val| {
                val.deinit(allocator);
            }
            tree.deinit();
        }
        try collatz_tree.generateCollatzBranches(allocator, &tree, upper_bound);
        try collatz_tree.buildCollatzSubtreeEdges(allocator, &edges, tree);
        std.debug.print("N={}, |branches|={}\n", .{ upper_bound, edges.items.len });
    }
}
