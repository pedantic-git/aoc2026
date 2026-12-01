#!/usr/bin/env ruby

puts ARGF.readlines.map(&:to_i).tally.max_by(3) {_2}.map(&:first).reduce(:*)