#!/usr/bin/env ruby

ARGF.readlines.map(&:to_i).tally.then {|t| %i[max_by min_by].each {|m| puts t.public_send(m, 3) {_2}.map(&:first).reduce(:*)}}
