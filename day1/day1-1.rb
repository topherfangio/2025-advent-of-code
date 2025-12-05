#!/usr/bin/env ruby

puts "Advent of Code - Day 1 - Part 1!"

lines = File.readlines("day1.txt")

zero_count = 0
start = 50
current = start

lines.each_with_index do |line, index|
  dir,num = [line[0], line[1..].strip]
  addsub = (dir == 'L') ? -1 : 1

  change = (addsub * num.to_i)
  current = (current + change) % 100
  zero_count += 1 if current == 0

  puts "[#{index}]: #{line.strip} #{change}, current: #{current}, zero_count: #{zero_count}"
end
