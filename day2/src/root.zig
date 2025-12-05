const std = @import("std");

pub const AppState = struct {
  sum: u64
};

pub fn find_bad_ids_in_range(allocator: std.mem.Allocator, state: *AppState, start_id: []const u8, end_id: []const u8) !void {
  const fixed_start_id = start_id;
  var fixed_end_id: []const u8 = undefined;

  if (end_id[end_id.len - 1] == '\n') {
    // Trim newline
    fixed_end_id = end_id[0..end_id.len - 1];
  } else {
    fixed_end_id = end_id;
  }

  std.debug.print("[debug] finding bad IDs between {s} and {s} with sum {any}\n", .{fixed_start_id, fixed_end_id, state.sum});

  const start_int = try std.fmt.parseInt(u64, fixed_start_id, 10);
  const end_int = try std.fmt.parseInt(u64, fixed_end_id, 10);
  var current_int = start_int;

  while (current_int <= end_int) {
    const current_str = std.fmt.allocPrint(allocator, "{}", .{current_int}) catch unreachable;

    // If the current number as a string has an odd length, it can't have a repeating pattern
    if (current_str.len % 2 == 1) {
      current_int += 1;
      continue;
    }

    const first_half = current_str[0..(current_str.len / 2)];
    const second_half = current_str[(current_str.len / 2)..current_str.len];

    if (std.mem.eql(u8, first_half, second_half)) {
      std.debug.print("[debug]   found bad ID: {s}\n", .{current_str});
      state.sum += current_int;
    }

    // Make sure we increment the current int to avoid infinite loops
    current_int += 1;
  }
}
