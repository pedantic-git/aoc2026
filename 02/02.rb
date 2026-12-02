#!/usr/bin/env ruby

INDICES = "roygbv".chars.zip(0..5).to_h.freeze
SORT_ORDER = "rvbgyo".chars.zip(0..5).to_h.freeze

def dist(from, to) = ((INDICES[to] - INDICES[from]) % 6).then { it.zero? ? 6 : it }

input = ARGF.read.chomp.chars.unshift("r")
p input.each_cons(2).map {dist(_1,_2)}.sum

input_sorted = input.sort_by {SORT_ORDER[it]}
p input_sorted.each_cons(2).map {dist(_1,_2)}.sum
