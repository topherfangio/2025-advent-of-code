const std = @import("std");
const day1 = @import("day1");

pub fn main() !void {
  // Setup memory allocator
  var gpa = std.heap.GeneralPurposeAllocator(.{}){};
  const allocator = gpa.allocator();

  // Intialize state
  var state = std.StringHashMap(i32).init(allocator);
  try state.put("zero_count", 0);
  try state.put("current", 50);

  // Slurp in the entire file
  const contents = try day1.load_file(allocator);
  defer allocator.free(contents);

  // Split on newlines and print each line
  var it = std.mem.splitScalar(u8, contents, '\n');
  while (it.next()) |line| {
    if (line.len == 0) continue; // skip empty trailing line

    const direction = try day1.get_direction(line);
    const num_clicks: usize = try day1.get_num_clicks(line);

    // std.debug.print("[debug] line: {s}, dir: {any}, clicks: {any}\n", .{line, direction, num_clicks});

    var i: usize = 0;

    // Run our algorithm
    while (i < num_clicks) : (i += 1) {
      // std.debug.print("[debug]   before click: current={any}\n", .{state.get("current") orelse null});
      try day1.click(&state, direction);
    }
  }

  // Prints to stderr, ignoring potential errors.
  std.debug.print("\n\nOutput: {?}, {?}\n", .{state.get("current") orelse null, state.get("zero_count") orelse null});
}
