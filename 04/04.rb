#!/usr/bin/env ruby

class Barcode < Struct.new(:inst)
  attr_reader :regexp
  
  def initialize(*)
    super
  end

  def min
    1.upto(inst.length).find {|n| can?(n)}
  end

  # Check if a barcode of length n is long enough
  def can?(n)
    0.upto(n-1).all? {|o| same?(n, o) }
  end

  # Check if every nth character at offset o is the same
  def same?(n, o)
    o.step(by: n, to: inst.length-1).filter_map {ch(it)}.uniq.count <= 1
  end

  # Get the char at i or nil if it's a ?
  def ch(i)
    inst[i].then { it == '?' ? nil : it }
  end
 
end

lines = ARGF.map(&:chomp)

p lines.sum { Barcode.new(it).min }
p Barcode.new(lines.join).min
