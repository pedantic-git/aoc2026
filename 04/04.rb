#!/usr/bin/env ruby

class Barcode < Struct.new(:inst)
  attr_reader :regexp
  
  def initialize(*)
    super
    inst.tr! '?', '.'
    @regexp = Regexp.new("\\A#{inst}")
  end

  def try(n)
    n.times.map do |p|
      inst.chars.each_with_index.find {|c,i| c != '.' && (i % n == p)}&.first || 'x'
    end.join
  end

  def matches?(pattern)
    rep = pattern*(inst.length.to_f/pattern.length).ceil
    regexp =~ rep
  end

  def min
    (1..inst.length).find {|n| matches? try(n)}
  end

end

p ARGF.sum { Barcode.new(it.chomp).min }
