#!/usr/bin/env ruby

class Password < Struct.new(:seed, :start, :length)

  attr_accessor :str, :n

  def initialize(*)
    super
    @n = 1
    @str = seed
  end

  def step!
    self.str += str[n-1, n].reverse
    self.n += 1
  end

  def compute
    while str.length < start+length-1
      step!
    end
    str[start-1, length]
  end

end

/Seed: (.*)\nPassword start: (\d+)\nPassword length: (\d+)/
  .match(ARGF.read)
  .then { p Password.new(it[1], it[2].to_i, it[3].to_i).compute }
