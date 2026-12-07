#!/usr/bin/env ruby

class Locations
  
  attr_reader :inst

  def initialize(io)
    @inst = {}
    io.each { load it }
  end

  def fold(loc)
    i = inst[loc]
    case i[:cmd]
    when :at
      [i[:x], i[:y]]
    when :from
      fold(i[:orig]).then { [it[0] + i[:x], it[1] + i[:y]] }
    when :between
      l,r = fold(i[:l]), fold(i[:r])
      [(l[0]+r[0])/2, (l[1]+r[1])/2]
    end
  end

  private

  def load(line)
    /(\w+) is (.*)/ =~ line
    inst[$1] = case $2
    when /at (\d+),(\d+)/
      {cmd: :at, x: $1.to_i, y: $2.to_i}
    when /([-+]\d+),([-+]\d+) from (\w+)/
      {cmd: :from, x: $1.to_i, y: $2.to_i, orig: $3}
    when /between (\w+) and (\w+)/
      {cmd: :between, l: $1, r: $2}
    else
      fail "Unknown: #{line}"
    end
  end
end

l = Locations.new(ARGF)
p l.fold("SHOVEL")
