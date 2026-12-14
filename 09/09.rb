#!/usr/bin/env ruby

require_relative '../grid'

class Mainboard < Grid

  PRICES = {
    '|' => 2,
    '-' => 3,
    'F' => 5,
    '7' => 7,
    'L' => 11,
    'J' => 13
  }
  
  CONS = {
    north: ['|', 'F', '7'],
    east:  ['-', '7', 'J'],
    south: ['|', 'L', 'J'],
    west:  ['-', 'F', 'L'],
  }

  # Given a vector, returns a hash where each dir is:
  # :con - connecting trace
  # :obs - obstruction or edge of grid
  # :dam - damaged trace
  def look(v)
    %i[north east south west].to_h do |d|
      case self[v + directions[d]]
      when '.'
        [d, :dam]
      when *CONS[d]
        [d, :con]
      else
        [d, :obs]
      end
    end
  end

  # Given a vector, return the two directions a new trace can be dropped at,
  # or nil if it can't
  def droppable?(v)
    return if self[v] != '.'
    look(v).then do |l|
      case l.values.sort
      in [:con|:dam, :dam, :obs, :obs]
        return l.keys.select {l[it] != :obs}
      in [*, :con, :con, *]
        return l.keys.select {l[it] == :con}
      else
        return
      end
    end
  end

  # Replace v with the droppable if it's allowed - return nil if not
  def replace!(v)
    droppable?(v)&.then do |dirs|
      self[v] = case dirs
      when [:north, :south]
        '|'
      when [:east, :west]
        '-'
      when [:east, :south]
        'F'
      when [:south, :west]
        '7'
      when [:north, :east]
        'L'
      when [:north, :west]
        'J'
      else
        fail "WTF? #{dirs.inspect}"
      end
    end
  end

  def pass!
    count {|coords,_| replace!(Vector[*coords])}
  end

  def run!
    loop { break if pass!.zero? }
  end

  def price
    sum do |coords,c|
      (PRICES[c] || 0) * (1 + coords[0] + 1000*coords[1])
    end
  end

  def color(_,c)
    case c
    when '#'
      {color: :red, mode: :bold}
    when '|', '-', 'F', '7', 'L', 'J'
      {color: :green, mode: :bold}
    else
      super
    end
  end
  
end

m = Mainboard.new(ARGF)
m.run!
puts m
puts m.price
