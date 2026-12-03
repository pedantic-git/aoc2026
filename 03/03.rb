#!/usr/bin/env ruby

require_relative '../grid'

class Square < Struct.new(:nw, :width)

  def ne = Vector[nw[0], nw[1]+width]
  def se = Vector[nw[0]+width, nw[1]+width]
  def sw = Vector[nw[0]+width, nw[1]]

  def vertices = [nw, ne, se, sw]

  # Rotate the square n spaces. Note, this means nw may not be a # any more
  def rotate(n)
    n %= width
    [
      nw + Vector[0,1]*n,
      ne + Vector[1,0]*n,
      se + Vector[0,-1]*n,
      sw + Vector[-1,0]*n
    ]
  end

  # Make up to width-1 rotations, since width rotations will just create the
  # same as the starting square
  def all_possible_rotations
    [vertices] + (1..width-1).map {rotate _1}
  end
end

class Forest < Grid

  # Given a vector, list all the possible squares with that vector as the
  # nw corner (will go out of bounds to the south - cheaper than checking)
  def possible_squares_from(v)
    1.upto(width-v[1]-1).map {|w| Square.new(v,w)}
  end

  # The same but include rotations
  def possible_rotated_squares_from(v)
    1.upto(width-v[1]-1).flat_map do |w|
      Square.new(v,w).all_possible_rotations
    end
  end

  # Count the number of actual squares with v as the nw corner
  def squares_at(v)
    return 0 if self[v] != '#'
    possible_squares_from(v).count {|s| s.vertices.all? {|v| self[v] == '#'}}
  end

  # Same but with rotations
  # This is incredibly slow because it checks so many combinations at every point in the grid - there are almost certainly many optimizations we could add
  # here.
  def rotated_squares_at(v)
    possible_rotated_squares_from(v).count {|s| s.all? {|v| self[v] == '#'}}
  end

  # Count the total number of squares in the grid
  def squares
    sum {|v,_| squares_at(v)}
  end

  # Count the total number of rotated squares in the grid
  def rotated_squares
    sum {|v,_| rotated_squares_at(v)}
  end

end

f = Forest.new(ARGF)
# p f.squares
p f.rotated_squares