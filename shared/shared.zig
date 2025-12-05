const std = @import("std");

///
/// Load the input file and return its contents
///
pub fn load_file(allocator: std.mem.Allocator, file_path: []const u8) ![]u8 {
  // NOTE: This file path is relative to where you CALL the executable from, not
  // where it lives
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
