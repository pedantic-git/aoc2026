#!/usr/bin/env ruby

require_relative '../grid'

class Forest < Grid

  # Given a vector, list all the possible squares with that vector as the
  # nw corner (will go out of bounds to the south - cheaper than checking)
  def possible_squares_from(v)
    1.upto(width-v[1]-1).map {|d| [
      v,
      Vector[v[0], v[1]+d],
      Vector[v[0]+d, v[1]+d],
      Vector[v[0]+d, v[1]]
    ]}
  end

  # Count the number of actual squares with v as the nw corner
  def squares_at(v)
    possible_squares_from(v).count {|s| s.all? {|v| self[v] == '#'}}
  end

  # Count the total number of squares in the grid
  def squares
    sum {|v,_| squares_at(v)}
  end

end

f = Forest.new(ARGF)
p f.squares

