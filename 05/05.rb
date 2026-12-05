#!/usr/bin/env ruby

class Microwave
  attr_reader :buttons
  
  def initialize(str)
    @buttons = str.scan(/\[(.*?)\]/).flatten
  end

  def combos
    0.upto(3).flat_map {buttons.repeated_permutation(it).to_a}
  end

  def press(order)
    order.inject(0) {|acc, button| acc = press_button(acc, button)}
  end

  def all_combos
    combos.map {press it}.uniq.sum
  end

  private

  def press_button(acc, button)
    case button
    when 'bksp'
      acc/10
    when 'oct'
      acc.to_s(8).to_i
    when /^\*(\d)/
      acc*$1.to_i
    when /^\/(\d)/
      acc/$1.to_i
    when /^(\d)->(\d)/
      acc.to_s.tr($1, $2).to_i
    when /^(\d)/
      acc*10 + $1.to_i
    else
      raise "Unknown button: #{button}"
    end
  end

end

m = Microwave.new(ARGF.read)
p m.all_combos
