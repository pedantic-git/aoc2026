#!/usr/bin/env ruby

class Logistics
  
  attr_reader :inst
  attr_accessor :acc

  def initialize(acc, io)
    @acc = acc
    @inst = io.readlines
  end

  def run!
    inst.each { inst! it }
  end

  private

  def inst!(str)
    case str
    when /if acc < (-?\d+)/
      return unless acc < $1.to_i
    when /if acc > (-?\d+)/
      return unless acc > $1.to_i
    end
    case str
    when /acc = acc \+ (-?\d+)/
      self.acc += $1.to_i
    when /acc = (-?\d+) - acc/
      self.acc = $1.to_i - acc
    end
  end
  
end

l = Logistics.new(2026, ARGF)
l.run!
p l.acc