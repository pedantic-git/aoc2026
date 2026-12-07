#!/usr/bin/env ruby

class Locations
  
  attr_reader :inst

  def initialize(io)
    @inst = {}
    io.each { load it }
  end

  def fold(loc)
    i = inst[loc]
    case i[0]
    when :at
      [i[1], i[2]]
    when :from
      o = fold(i[1])
      [o[0] + i[2], o[1] + i[3]]
    when :between
      l,r = fold(i[1]), fold(i[2])
      [(l[0]+r[0])/2, (l[1]+r[1])/2]
    end
  end

  private

  def load(line)
    /(\w+) is (.*)/ =~ line
    inst[$1] = case $2
    when /at (\d+),(\d+)/
      [:at, $1.to_i,$2.to_i]
    when /([-+]\d+),([-+]\d+) from (\w+)/
      [:from, $3, $1.to_i, $2.to_i]
    when /between (\w+) and (\w+)/
      [:between, $1, $2]
    else
      fail "Unknown: #{line}"
    end
  end
  
end

l = Locations.new(ARGF)
p l.fold("SHOVEL")
