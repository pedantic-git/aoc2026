#!/usr/bin/env ruby

def to_ind(str) = str.chars.each_with_index.to_h.freeze

INDICES = to_ind "roygbv"
SORT_ORDER = to_ind "rvbgyo"

def dist(from, to) = ((INDICES[to] - INDICES[from]) % 6).
  then { it.zero? ? 6 : it } # can't move 0 - jump ahead a whole cycle

def longest(input) = input.each_cons(2).map {dist(_1,_2)}.sum

input = ARGF.read.chomp.chars.unshift("r")

p longest(input)
p longest(input.sort_by {SORT_ORDER[it]})
