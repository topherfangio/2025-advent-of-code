const std = @import("std");
const day2 = @import("day2");
const shared = @import("shared");

pub fn main() !void {
  // Setup memory allocator
  var gpa = std.heap.GeneralPurposeAllocator(.{}){};
  const allocator = gpa.allocator();

  // Slurp in the entire file
  const contents = try shared.load_file(allocator, "day2.txt");
  defer allocator.free(contents);

  var state = day2.AppState{
    .sum = 0
  };

  // Split on commas
  var it = std.mem.splitScalar(u8, contents, ',');
  while (it.next()) |line| {
    if (line.len == 0) continue; // skip empty trailing line
    // std.debug.print("[debug] line: {s}\n", .{line});

    var split_line = std.mem.splitScalar(u8, line, '-');
    const start_id = split_line.next() orelse continue;
    const end_id = split_line.next() orelse continue;

    try day2.find_bad_ids_in_range(allocator, &state, start_id, end_id);
  }

  std.debug.print("\nDay2: Output: {d}\n", .{state.sum});
}
