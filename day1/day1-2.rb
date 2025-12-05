#!/usr/bin/env ruby
puts "Advent of Code - Day 1 / Part 2!"

lines = File.readlines("day1.txt")
state = { zero_count: 0, current: 50 }

def parse(input)
  (input[0] == 'L' ? -1 : 1) * input[1..].to_i
end

def click(state, num)
  # puts "state: #{state}, #{num}"

  state[:current] = state[:current] + num

  state[:current] = 0 if state[:current] == 100
  state[:current] = 99 if state[:current] == -1

  state[:zero_count] += 1 if state[:current] == 0
end

lines.each_with_index do |line,index|
  change = parse(line)

  change.abs.times do
    num = change.positive? ? 1 : -1

    click(state, num)
  end

  puts "[#{index}]: #{line.strip} #{state[:zero_count]}"
end
