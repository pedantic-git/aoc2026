#!/usr/bin/env ruby

class Locations
  
  attr_reader :inst

  def initialize(io)
    @inst = {}
    io.each { load it }
    loop { break unless rollup! }
  end

  # Find one instruction that can be rolled up and return true.
  # Return false if no such instruction can be found
  def rollup!
    inst.each {|k, i| return true if attempt_rollup!(k, i)}
    return false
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

  def attempt_rollup!(k, i)
    return if i[:cmd] == :at # already found
    # We know where orig is so we can roll this one up
    if i[:cmd] == :from && inst.dig(i[:orig], :cmd) == :at
      inst[k] = {
        cmd: :at,
        x: inst[i[:orig]][:x] + i[:x],
        y: inst[i[:orig]][:y] + i[:y],
      }
      return true
    end
    # We know where l and r are so we can roll this one up
    if i[:cmd] == :between && inst.dig(i[:l], :cmd) == :at && inst.dig(i[:r], :cmd) == :at
      inst[k] = {
        cmd: :at,
        x: (inst[i[:l]][:x] + inst[i[:r]][:x]) / 2,
        y: (inst[i[:l]][:y] + inst[i[:r]][:y]) / 2,
      }
      return true
    end
    return false
  end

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
p l.inst["SHOVEL"]
p l.inst["X"]
