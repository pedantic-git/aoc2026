#!/usr/bin/env ruby

class Microwave
  attr_reader :buttons, :possibilities
  
  def initialize(str)
    @buttons = str.scan(/\[(.*?)\]/).flatten
    @possibilities = Set.new([0])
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

  # Finds all the possible numbers and then returns the sum of them
  def find_all_possibilities!
    loop do
      break unless expand!
    end
    possibilities.sum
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

  # Press all the buttons when the display reads acc and return anything <= 9999
  def press_all(acc)
    buttons.map {|b| press_button(acc, b)}.select {it <= 9999}
  end

  # Expand possibilities by pressing all the buttons on all of them
  # return true if possibilities expanded
  def expand!
    old_length = possibilities.length
    possibilities.merge(possibilities.flat_map {press_all(it)})
    possibilities.length != old_length
  end

end

m = Microwave.new(ARGF.read)
p m.all_combos
p m.find_all_possibilities!
