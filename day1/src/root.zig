//! By convention, root.zig is the root source file when making a library.
const std = @import("std");

///
/// Load the input file and return its contents
///
pub fn load_file(allocator: std.mem.Allocator) ![]u8 {
  // NOTE: This file path is relative to where you CALL the executable from, not
  // where it lives
  const file_path = "day1.txt";
  const file = try std.fs.cwd().openFile(file_path, .{ .mode = .read_only });
  defer file.close();

  const max_file_size = 1024 * 1024 * 2; // 2 MiB

  // Setup the buffer & reader
  var file_buffer: [max_file_size]u8 = undefined;
  var file_reader = file.reader(&file_buffer);
  var reader = &file_reader.interface;

  // Slurp in the entire file
  return try reader.allocRemaining(allocator, .limited(max_file_size));
}

///
/// Returns a number indicating direction based on input string
///
pub fn get_direction(input: []const u8) !i32 {
  return if (input[0] == 'L') -1 else 1;
}

///
/// Returns the number of clicks indicated by the input string
///
pub fn get_num_clicks(input: []const u8) !usize {
  const num_str = input[1..];
  const num = try std.fmt.parseInt(usize, num_str, 10);

  return num;
}

///
/// Perform a "click" operation on the given state with the given number
///
pub fn click(state: *std.StringHashMap(i32), num: i32) !void {
  // This function does nothing.
  const current = state.get("current") orelse 0;

  try state.put("current", current + num);

  // If we have hit the top, wrap back to the bottom
  if ((state.get("current") orelse null) == 100) {
    try state.put("current", 0);
  }

  // If we have hit the bottom, wrap back to the top
  if ((state.get("current") orelse null) == -1) {
    try state.put("current", 99);
  }

  // Count how many times we have hit zero
  if ((state.get("current") orelse null) == 0) {
    try state.put("zero_count", (state.get("zero_count") orelse 0) + 1);
  }
}
